package com.parabank.pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class RegisterPage extends BasePage {

    @FindBy(id = "customer.firstName")
    private WebElement firstNameInput;

    @FindBy(id = "customer.lastName")
    private WebElement lastNameInput;

    @FindBy(id = "customer.address.street")
    private WebElement addressInput;

    @FindBy(id = "customer.address.city")
    private WebElement cityInput;

    @FindBy(id = "customer.address.state")
    private WebElement stateInput;

    @FindBy(id = "customer.address.zipCode")
    private WebElement zipCodeInput;

    @FindBy(id = "customer.phoneNumber")
    private WebElement phoneNumberInput;

    @FindBy(id = "customer.ssn")
    private WebElement ssnInput;

    @FindBy(id = "customer.username")
    private WebElement usernameInput;

    @FindBy(id = "customer.password")
    private WebElement passwordInput;

    @FindBy(id = "repeatedPassword")
    private WebElement confirmPasswordInput;

    @FindBy(xpath = "//input[@value='Register']")
    private WebElement registerButton;

    @FindBy(xpath = "//h1[@class='title']")
    private WebElement pageTitle;

    @FindBy(xpath = "//p[contains(text(),'Your account was created successfully')]")
    private WebElement successMessage;

    public RegisterPage(WebDriver driver) {
        super(driver);
    }

    public void fillRegistrationForm(String firstName, String lastName, String address, 
                                     String city, String state, String zipCode, 
                                     String phoneNumber, String ssn, String username, 
                                     String password) {
        sendKeys(firstNameInput, firstName);
        sendKeys(lastNameInput, lastName);
        sendKeys(addressInput, address);
        sendKeys(cityInput, city);
        sendKeys(stateInput, state);
        sendKeys(zipCodeInput, zipCode);
        sendKeys(phoneNumberInput, phoneNumber);
        sendKeys(ssnInput, ssn);
        sendKeys(usernameInput, username);
        sendKeys(passwordInput, password);
        sendKeys(confirmPasswordInput, password);
    }

    public void clickRegisterButton() {
        click(registerButton);
    }

    public boolean isRegistrationSuccessful() {
        return isElementDisplayed(successMessage);
    }

    public String getSuccessMessage() {
        return getText(successMessage);
    }

    public String getPageTitle() {
        return getText(pageTitle);
    }
}
