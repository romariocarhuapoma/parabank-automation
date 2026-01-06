# ParaBank Automation Test Suite

Proyecto de automatización de pruebas para ParaBank:
- Pruebas de API con Karate Framework
- Pruebas de UI con Selenium + TestNG

## Requisitos

- Java JDK 11+
- Maven 3.6+
- Google Chrome (ChromeDriver se descarga automáticamente)

## Estructura del Proyecto

```
parabank-automation/
├── src/
│   ├── main/java/com/parabank/
│   │   ├── config/
│   │   │   └── ConfigReader.java          # Lector de configuraciones
│   │   ├── pages/                          # Page Object Model
│   │   │   ├── BasePage.java
│   │   │   ├── LoginPage.java
│   │   │   ├── RegisterPage.java
│   │   │   └── AccountsOverviewPage.java
│   │   └── utils/
│   │       ├── DriverManager.java          # Gestión de WebDriver
│   │       └── TestDataGenerator.java      # Generador de datos de prueba
│   └── test/
│       ├── java/com/parabank/
│       │   ├── api/
│       │   │   ├── KarateRunner.java       # Runner de Karate
│       │   │   └── ParallelKarateRunner.java
│       │   └── ui/
│       │       ├── BaseTest.java
│       │       ├── LoginTest.java
│       │       └── UserRegistrationTest.java
│       └── resources/
│           ├── features/                    # Karate Feature Files
│           │   ├── 01-login.feature
│           │   ├── 02-create-account.feature
│           │   ├── 03-get-accounts.feature
│           │   ├── 04-transfer.feature
│           │   ├── 05-transactions.feature
│           │   └── 06-end-to-end-flow.feature
│           ├── karate-config.js
│           ├── config.properties
│           ├── testng.xml
│           └── logback-test.xml
├── pom.xml
├── .gitignore
└── README.md
```

## Instalación

```bash
mvn clean install -DskipTests
```

## Configuración

### Usuario de Prueba para API

Antes de ejecutar las pruebas de API, crear un usuario en ParaBank:

1. Ir a: https://parabank.parasoft.com/parabank/register.htm
2. Registrar usuario con credenciales:
   - Username: `capillo`
   - Password: `tester`

Si usas otras credenciales, actualiza los archivos `.feature` en la sección `Background`.

## Ejecución de Pruebas

### Pruebas de API

```bash
mvn clean test -Dtest=KarateRunner
```

### Pruebas de UI

```bash
mvn test -Pselenium-ui
```

## Reportes

### API (Karate)
```
target/karate-reports/karate-summary.html
```

### UI (TestNG)
```
target/surefire-reports/index.html
target/surefire-reports/emailable-report.html
```

### Screenshots
```
target/screenshots/
```
Se capturan automáticamente al pasar o fallar cada test.

## Pruebas Implementadas

### Pruebas de API (Karate)

#### 1. Login API (`01-login.feature`)
- Autenticar usuario con credenciales válidas
- Verificar detalles del cliente
- Validar errores con credenciales inválidas

Endpoint: `GET /login/{username}/{password}`

#### 2. Create Account API (`02-create-account.feature`)
- Crear cuentas SAVINGS y CHECKING
- Validar errores con IDs inválidos

Endpoint: `POST /createAccount`

#### 3. Get Accounts API (`03-get-accounts.feature`)
- Obtener todas las cuentas del cliente
- Verificar tipos de cuenta y saldos
- Validar cuenta nueva en lista
- Obtener cuenta específica por ID

Endpoints: 
- `GET /customers/{customerId}/accounts`
- `GET /accounts/{accountId}`

#### 4. Transfer Funds API (`04-transfer.feature`)
- Transferir fondos entre cuentas
- Verificar actualización de saldos
- Validar casos negativos (fondos insuficientes, montos inválidos)

Endpoint: `POST /transfer`

#### 5. Transactions API (`05-transactions.feature`)
- Obtener transacciones de una cuenta
- Verificar tipos y timestamps
- Validar transacciones en historial

Endpoint: `GET /accounts/{accountId}/transactions`


### Pruebas de UI (Selenium + TestNG)

#### 1. User Registration (`UserRegistrationTest.java`)
- Registro exitoso con datos dinámicos
- Verificar acceso a página de registro

#### 2. Login (`LoginTest.java`)
- Login exitoso después de registro
- Login con credenciales inválidas
- Múltiples ejecuciones con diferentes usuarios

## Características

- **Generación dinámica de datos**: Usuarios únicos con timestamps para ejecuciones repetibles
- **Page Object Model**: Arquitectura mantenible para pruebas UI
- **Screenshots automáticos**: Captura de evidencia en cada test
- **WebDriverManager**: Descarga automática de ChromeDriver
- **Dual framework**: Karate para API, Selenium + TestNG para UI

## Notas

- Usuario de prueba debe existir antes de ejecutar pruebas API
- ParaBank permite sobregiros, por lo que algunas cuentas pueden tener saldo negativo
- Screenshots se capturan automáticamente en `target/screenshots/`

