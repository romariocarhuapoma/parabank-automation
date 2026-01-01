Feature: Pruebas de API - Autenticación de Usuario

  Background:
    * url baseUrl
    * def testUsername = 'capillo'
    * def testPassword = 'tester'
    * configure headers = { Accept: 'application/json', Content-Type: 'application/json' }

  Scenario: Autenticar usuario con credenciales válidas
    Given path 'login', testUsername, testPassword
    When method GET
    Then status 200
    And match response.id == '#number'
    And match response.firstName == '#string'
    And match response.lastName == '#string'
    And match response.ssn == '#string'
    * def customerId = response.id
    * print 'Authenticated Customer ID:', customerId

  Scenario: Verificar que se retornan los detalles del cliente
    Given path 'login', testUsername, testPassword
    When method GET
    Then status 200
    And match response == 
    """
    {
      id: '#number',
      firstName: '#string',
      lastName: '#string',
      address: {
        street: '#string',
        city: '#string',
        state: '#string',
        zipCode: '#string'
      },
      phoneNumber: '#string',
      ssn: '#string'
    }
    """

  Scenario: Verificar que login con credenciales inválidas retorna error
    Given path 'login', 'invaliduser', 'invalidpass'
    When method GET
    Then status 400

  Scenario: Verificar que login sin credenciales retorna error
    Given path 'login', '', ''
    When method GET
    Then status 404
