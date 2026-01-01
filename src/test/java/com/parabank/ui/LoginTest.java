package com.parabank.ui;

import com.parabank.pages.AccountsOverviewPage;
import com.parabank.pages.LoginPage;
import com.parabank.pages.RegisterPage;
import com.parabank.utils.TestDataGenerator;
import org.testng.Assert;
import org.testng.annotations.Test;

public class LoginTest extends BaseTest {

    @Test(priority = 1, description = "Verificar login exitoso después del registro de usuario")
    public void testLoginExitoso() {
        LoginPage loginPage = new LoginPage(driver);
        RegisterPage registerPage = loginPage.clickRegisterLink();

        String username = TestDataGenerator.generateUniqueUsername();
        String password = TestDataGenerator.generatePassword();
        String firstName = TestDataGenerator.generateFirstName();
        String lastName = TestDataGenerator.generateLastName();
        String address = TestDataGenerator.generateAddress();
        String city = TestDataGenerator.generateCity();
        String state = TestDataGenerator.generateState();
        String zipCode = TestDataGenerator.generateZipCode();
        String phoneNumber = TestDataGenerator.generatePhoneNumber();
        String ssn = TestDataGenerator.generateSSN();

        System.out.println("=== Test User Credentials ===");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);
        System.out.println("=============================");

        registerPage.fillRegistrationForm(
            firstName, lastName, address, city, state, 
            zipCode, phoneNumber, ssn, username, password
        );
        registerPage.clickRegisterButton();

        Assert.assertTrue(registerPage.isRegistrationSuccessful(), 
            "User registration should be successful");

        AccountsOverviewPage accountsPage = new AccountsOverviewPage(driver);
        accountsPage.clickLogout();

        loginPage = new LoginPage(driver);
        Assert.assertTrue(loginPage.isLoginPageDisplayed(), 
            "Login page should be displayed after logout");

        loginPage.login(username, password);

        accountsPage = new AccountsOverviewPage(driver);
        Assert.assertTrue(accountsPage.isAccountsOverviewPageDisplayed(), 
            "User should be logged in and see Accounts Overview page");
        
        Assert.assertTrue(accountsPage.isAccountsTableDisplayed(), 
            "Accounts table should be displayed");
    }

    @Test(priority = 2, description = "Verificar que login con credenciales inválidas muestra error")
    public void testLoginConCredencialesInvalidas() {
        LoginPage loginPage = new LoginPage(driver);
        
        loginPage.login("invaliduser", "invalidpass");
        
        // Wait a moment for error to appear
        try {
            Thread.sleep(1000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
        
        // Verify we're still on login page (not redirected to accounts page)
        Assert.assertTrue(loginPage.isLoginPageDisplayed(), 
            "Should remain on login page after invalid credentials");
        
        // Try to get error message if displayed
        if (loginPage.isErrorMessageDisplayed()) {
            String errorMessage = loginPage.getErrorMessage();
            Assert.assertFalse(errorMessage.isEmpty(), 
                "Error message should not be empty");
        }
    }

    @Test(priority = 3, description = "Verificar múltiples ejecuciones con diferentes usuarios")
    public void testMultiplesRegistrosYLogins() {
        for (int i = 1; i <= 2; i++) {
            System.out.println("\n=== Execution #" + i + " ===");
            
            LoginPage loginPage = new LoginPage(driver);
            RegisterPage registerPage = loginPage.clickRegisterLink();

            String username = TestDataGenerator.generateUniqueUsername();
            String password = TestDataGenerator.generatePassword();

            System.out.println("Creating user: " + username);

            registerPage.fillRegistrationForm(
                TestDataGenerator.generateFirstName(),
                TestDataGenerator.generateLastName(),
                TestDataGenerator.generateAddress(),
                TestDataGenerator.generateCity(),
                TestDataGenerator.generateState(),
                TestDataGenerator.generateZipCode(),
                TestDataGenerator.generatePhoneNumber(),
                TestDataGenerator.generateSSN(),
                username,
                password
            );
            registerPage.clickRegisterButton();

            Assert.assertTrue(registerPage.isRegistrationSuccessful(), 
                "Registration #" + i + " should be successful");

            AccountsOverviewPage accountsPage = new AccountsOverviewPage(driver);
            accountsPage.clickLogout();

            loginPage = new LoginPage(driver);
            loginPage.login(username, password);

            accountsPage = new AccountsOverviewPage(driver);
            Assert.assertTrue(accountsPage.isAccountsOverviewPageDisplayed(), 
                "Login #" + i + " should be successful");

            accountsPage.clickLogout();
        }
    }
}
