*** Settings ***
Documentation    To validate the Login form
Library    SeleniumLibrary
Library    Collections
Library    String
Library    ../CustomLibraries/Shop.py
Test Setup    open the browser with Mortgage payment url
Test Teardown    Close Browser session
Resource    ../tests/resource.robot
Resource    LoginPage.robot
Resource    ShopPage.robot
Resource    CheckoutPage.robot
Resource    PurchasePage.robot

*** Variables ***
@{list_of_products}    Blackberry    Nokia Edge
${country_name}    India

*** Test Cases ***
Validate UnSuccessful Login
    LoginPage.Fill the login form    ${user_name}    ${invalid_password}
    LoginPage.wait until Element is located in the page
    LoginPage.verify error message is correct

Validate Cards display in the Shopping page
    LoginPage.Fill the login form    ${user_name}    ${valid_password}
    ShopPage.wait until Element is located in the page
    ShopPage.Verify Card titles in the Shop Page
    Add Items To Cart And Checkout    ${list_of_products}
    CheckoutPage.Verify items in the Checkout Page and proceed
    PurchasePage.Enter the Country and select the terms   ${country_name}
    PurchasePage.Purchase the Product and Confirm the Purchase


Fill the Login Details and Login Form
    LoginPage.Fill the Login Details and Login Form
