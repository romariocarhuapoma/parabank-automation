Feature: Pruebas de API - Crear Nueva Cuenta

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
    * def existingAccounts = response
    * def fundingAccountId = existingAccounts[0].id

  Scenario: Crear una nueva cuenta SAVINGS (Ahorros)
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = fundingAccountId
    When method POST
    Then status 200
    And match response.id == '#number'
    And match response.customerId == customerId
    And match response.type == 'SAVINGS'
    And match response.balance == '#number'
    And assert response.balance >= 0
    * def newAccountId = response.id
    * print 'New SAVINGS Account Created:', newAccountId

  Scenario: Crear una nueva cuenta CHECKING (Corriente)
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 0
    And param fromAccountId = fundingAccountId
    When method POST
    Then status 200
    And match response.id == '#number'
    And match response.customerId == customerId
    And match response.type == 'CHECKING'
    And match response.balance == '#number'
    And assert response.balance >= 0

  Scenario: Verificar error al crear cuenta con customer ID inválido
    Given path 'createAccount'
    And param customerId = 999999
    And param newAccountType = 1
    And param fromAccountId = fundingAccountId
    When method POST
    Then status 400

  Scenario: Verificar error al crear cuenta con cuenta de fondeo inválida
    Given path 'createAccount'
    And param customerId = customerId
    And param newAccountType = 1
    And param fromAccountId = 999999
    When method POST
    Then status 400
