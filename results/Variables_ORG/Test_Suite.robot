*** Settings ***
Library     SeleniumLibrary
Library     String
Resource    VRB.robot
Resource    Testcase_Sauce.robot

*** Test Cases ***
Login Test 
    Login Web
    Title Should Be            Swag Labs
    Close Browser

Logout Test
    Login Web
    Logout Web
    Wait Until Element Is Visible    ${Login_Button}    timeout=5s
    Element Should Be Visible        ${Login_Button}
    Close Browser

Add To Cart Test
    Login Web
    Add Order To Cart
    Verify Cart
    Close Browser

Verify Cart Count Test
    Login Web
    Add Order To Cart
    Verify Cart Count    6
    Close Browser

Buy Test
    Login Web
    Add Order To Cart
    Checkout    sarawut    test    12345 
    Verify Order Complete
    Close Browser

Dropdown Sort Test
    Login Web
    Dropdown Sort     lohi
    Close Browser

Verify Price Total Test
    Login Web
    Add Order To Cart
    Checkout2          Sarawut    Test    12345
    Verify Price Total
    Finish Order
    Verify Order Complete
    Close Browser

Contact Test
    Login Web
    Contact Success and Verify
  