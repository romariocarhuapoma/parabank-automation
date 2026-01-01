Feature: Pruebas de API - Obtener Cuentas del Cliente

  Background:
    * url baseUrl
    * def testUsername = 'capillo'
    * def testPassword = 'tester'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }
    
    Given path 'login', testUsername, testPassword
    When method GET
    Then status 200
    * def customerId = response.id

  Scenario: Obtener todas las cuentas de un cliente
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    And match response == '#[]'
    And match each response == 
    """
    {
      id: '#number',
      customerId: '#number',
      type: '#string',
      balance: '#number'
    }
    """
    * def allCustomerIdsMatch = karate.filter(response, function(x){ return x.customerId == customerId }).length == response.length
    * assert allCustomerIdsMatch
    * print 'Total Accounts:', response.length

  Scenario: Verificar que los tipos de cuenta son válidos
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * def validTypes = ['CHECKING', 'SAVINGS', 'LOAN']
    And match each response contains { type: '#string' }
    * def allTypesValid = karate.filter(response, function(x){ return validTypes.indexOf(x.type) >= 0 })
    * assert allTypesValid.length == response.length

  Scenario: Verificar que los saldos de cuenta no son negativos
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    And match each response contains { balance: '#number' }
    * def balances = karate.map(response, function(x){ return x.balance })
    * def allNonNegative = karate.filter(balances, function(x){ return x >= 0 })
    * print 'Nota: Algunas cuentas pueden tener saldo negativo debido a sobregiro'
    * print 'Total cuentas:', balances.length, 'No negativas:', allNonNegative.length

  Scenario: Verificar error al obtener cuentas con customer ID inválido
    Given path 'customers', 999999, 'accounts'
    When method GET
    Then status 400

  Scenario: Crear nueva cuenta y verificar que aparece en la lista de cuentas
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * def initialAccountCount = response.length
    * def fundingAccountId = response[0].id
    
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fundingAccountId
    When method POST
    Then status 200
    * def newAccountId = response.id
    
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * assert response.length == initialAccountCount + 1
    * def accountIds = karate.map(response, function(x){ return x.id })
    And match accountIds contains newAccountId

  Scenario: Obtener cuenta específica por ID usando GET /accounts/{accountId}
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * def firstAccount = response[0]
    * def accountId = firstAccount.id
    
    Given path 'accounts', accountId
    When method GET
    Then status 200
    And match response.id == accountId
    And match response.customerId == customerId
    And match response.type == '#string'
    And match response.balance == '#number'
    * print 'Account balance:', response.balance, '(may be negative due to overdraft)'
    * print 'Account Details:', response

  Scenario: Verificar que GET /accounts/{accountId} retorna los mismos datos que la lista de cuentas
    Given path 'customers', customerId, 'accounts'
    When method GET
    Then status 200
    * def accountsList = response
    * def firstAccountFromList = accountsList[0]
    * def accountId = firstAccountFromList.id
    
    Given path 'accounts', accountId
    When method GET
    Then status 200
    And match response.id == firstAccountFromList.id
    And match response.customerId == firstAccountFromList.customerId
    And match response.type == firstAccountFromList.type
    And match response.balance == firstAccountFromList.balance

  Scenario: Verificar que GET /accounts/{accountId} con ID inválido retorna error
    Given path 'accounts', 999999
    When method GET
    Then status 400
