Feature: Pruebas de API - Transacciones de Cuenta

  Background:
    * url baseUrl
    * def testUsername = 'capillo'
    * def testPassword = 'tester'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }
    
    Given path 'login', testUsername, testPassword
    When method GET
    Then status 200
    * def customerId = response.id
    
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * def fromAccountId = response[0].id

  Scenario: Obtener transacciones de una cuenta
    Given path 'accounts', fromAccountId, 'transactions'
    When method GET
    Then status 200
    And match response == '#[]'
    And match each response == 
    """
    {
      id: '#number',
      accountId: '#number',
      type: '#string',
      date: '#number',
      amount: '#number',
      description: '#string'
    }
    """
    * print 'Total Transactions:', response.length

  Scenario: Verificar que los tipos de transacción son válidos
    Given path 'accounts', fromAccountId, 'transactions'
    When method GET
    Then status 200
    * def validTypes = ['Credit', 'Debit']
    And match each response contains { type: '#string' }
    * def allTypesValid = karate.filter(response, function(x){ return validTypes.indexOf(x.type) >= 0 })
    * assert allTypesValid.length == response.length

  Scenario: Verificar que todas las transacciones tienen timestamps
    Given path 'accounts', fromAccountId, 'transactions'
    When method GET
    Then status 200
    And match each response contains { date: '#number' }
    * def allHaveDates = karate.filter(response, function(x){ return x.date > 0 })
    * assert allHaveDates.length == response.length

  Scenario: Crear transferencia y verificar que aparece en el historial
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    Given path 'accounts', toAccountId, 'transactions'
    When method GET
    Then status 200
    * def initialTransactionCount = response.length
    
    * def transferAmount = 75.50
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = transferAmount
    When method POST
    Then status 200
    
    Given path 'accounts', toAccountId, 'transactions'
    When method GET
    Then status 200
    * assert response.length > initialTransactionCount
    * def latestTransaction = response[response.length - 1]
    And match latestTransaction.amount == transferAmount
    And match latestTransaction.type == 'Credit'
    And match latestTransaction.accountId == toAccountId
    * assert latestTransaction.date > 0
    * print 'Latest Transaction:', latestTransaction

  Scenario: Verificar que el monto de transacción coincide con el monto transferido
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    * def transferAmount = 123.45
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = transferAmount
    When method POST
    Then status 200
    
    Given path 'accounts', toAccountId, 'transactions'
    When method GET
    Then status 200
    * def creditTransactions = karate.filter(response, function(x){ return x.type == 'Credit' && x.amount == transferAmount })
    * assert creditTransactions.length > 0

  Scenario: Verificar que obtener transacciones con cuenta inválida retorna error
    Given path 'accounts', 999999, 'transactions'
    When method GET
    Then status 400
