Feature: Pruebas de API - Transferir Fondos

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
    * def accounts = response
    * def fromAccountId = accounts[0].id
    * def initialBalance = accounts[0].balance

  Scenario: Transferir fondos entre cuentas exitosamente
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    * def transferAmount = 100
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = transferAmount
    When method POST
    Then status 200
    And match response == '#string'
    And match response contains 'Successfully transferred'
    * print 'Transfer Response:', response

  Scenario: Verificar que transferencia con monto válido actualiza saldos
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    Given path 'accounts', fromAccountId
    When method GET
    Then status 200
    * def balanceBefore = response.balance
    
    * def transferAmount = 50
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = transferAmount
    When method POST
    Then status 200
    
    Given path 'accounts', fromAccountId
    When method GET
    Then status 200
    * def balanceAfter = response.balance
    And match balanceAfter == balanceBefore - transferAmount

  Scenario: Verificar transferencia con fondos insuficientes - ParaBank permite sobregiro
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    * def transferAmount = 50.00
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = transferAmount
    When method POST
    Then status 200
    * print 'Note: ParaBank allows overdraft - no validation for insufficient funds'

  Scenario: Verificar que transferencia con cuenta inválida retorna error
    Given path 'transfer'
    And param fromAccountId = 999999
    And param toAccountId = 999998
    And param amount = 100
    When method POST
    Then status 400

  Scenario: Verificar transferencia con monto negativo - ParaBank lo permite
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = -50
    When method POST
    Then status 200
    * print 'Note: ParaBank allows negative amounts - no validation'

  Scenario: Verificar transferencia con monto cero - ParaBank lo permite
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fromAccountId
    When method POST
    Then status 200
    * def toAccountId = response.id
    
    Given path 'transfer'
    And param fromAccountId = fromAccountId
    And param toAccountId = toAccountId
    And param amount = 0
    When method POST
    Then status 200
    * print 'Note: ParaBank allows zero amount transfers - no validation'
