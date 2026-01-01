package com.parabank.ui;

import com.parabank.pages.LoginPage;
import com.parabank.pages.RegisterPage;
import com.parabank.utils.TestDataGenerator;
import org.testng.Assert;
import org.testng.annotations.Test;

public class UserRegistrationTest extends BaseTest {

    @Test(priority = 1, description = "Verificar que el usuario puede registrar una nueva cuenta exitosamente")
    public void testRegistroDeUsuario() {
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

        System.out.println("=== Registration Test Data ===");
        System.out.println("Username: " + username);
        System.out.println("Password: " + password);
        System.out.println("Name: " + firstName + " " + lastName);
        System.out.println("==============================");

        registerPage.fillRegistrationForm(
            firstName, lastName, address, city, state, 
            zipCode, phoneNumber, ssn, username, password
        );
        registerPage.clickRegisterButton();

        Assert.assertTrue(registerPage.isRegistrationSuccessful(), 
            "Registration should be successful");
        
        String successMessage = registerPage.getSuccessMessage();
        Assert.assertTrue(successMessage.contains("successfully"), 
            "Success message should be displayed");
    }

    @Test(priority = 2, description = "Verificar que la página de registro es accesible")
    public void testAccesoAPaginaDeRegistro() {
        LoginPage loginPage = new LoginPage(driver);
        RegisterPage registerPage = loginPage.clickRegisterLink();

        String pageTitle = registerPage.getPageTitle();
        Assert.assertTrue(pageTitle.contains("Signing up"), 
            "Registration page should be displayed");
    }
}
