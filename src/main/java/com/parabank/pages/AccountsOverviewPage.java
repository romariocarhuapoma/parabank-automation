package com.parabank.pages;

import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountsOverviewPage extends BasePage {

    @FindBy(xpath = "//h1[@class='title']")
    private WebElement pageTitle;

    @FindBy(xpath = "//p[@class='smallText']")
    private WebElement welcomeMessage;

    @FindBy(linkText = "Log Out")
    private WebElement logoutLink;

    @FindBy(xpath = "//table[@id='accountTable']")
    private WebElement accountsTable;

    @FindBy(linkText = "Open New Account")
    private WebElement openNewAccountLink;

    @FindBy(linkText = "Accounts Overview")
    private WebElement accountsOverviewLink;

    @FindBy(linkText = "Transfer Funds")
    private WebElement transferFundsLink;

    public AccountsOverviewPage(WebDriver driver) {
        super(driver);
    }

    public boolean isAccountsOverviewPageDisplayed() {
        return isElementDisplayed(pageTitle) && pageTitle.getText().contains("Accounts Overview");
    }

    public String getWelcomeMessage() {
        return getText(welcomeMessage);
    }

    public boolean isAccountsTableDisplayed() {
        return isElementDisplayed(accountsTable);
    }

    public void clickLogout() {
        click(logoutLink);
    }

    public void clickOpenNewAccount() {
        click(openNewAccountLink);
    }

    public void clickTransferFunds() {
        click(transferFundsLink);
    }

    public String getPageTitle() {
        return getText(pageTitle);
    }
}
