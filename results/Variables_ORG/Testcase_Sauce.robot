*** Settings ***
Library     SeleniumLibrary
Resource    VRB.robot

*** Keywords ***
Login Web
    ${options}=    Evaluate
    ...    selenium.webdriver.ChromeOptions()    modules=selenium.webdriver
    Call Method    ${options}    add_argument    --disable-save-password-bubble
    Call Method    ${options}    add_experimental_option    prefs
    ...    ${{ {"credentials_enable_service": False, "profile.password_manager_enabled": False, "profile.password_manager_leak_detection": False} }}
    Create Webdriver    Chrome    options=${options}
    Go To           ${URL}
    Input Text      ${Username_Field}    standard_user
    Input Text      ${Password_Field}    secret_sauce
    Click Button    ${Login_Button}

Logout Web
    Click Element    ${Menu_Button}
    Wait Until Element Is Visible    ${Logout_Button}    timeout=5s
    Click Element    ${Logout_Button}

Add Order To Cart
    Click Button    ${Backpack_Button}
    Click Button    ${Bikelight_Button}
    Click Button    ${BoltTshirt_Button}
    Click Button    ${Fleecejacket_Button}
    Click Button    ${Onesie_Button}
    Click Button    ${RedTshirt_Button}
    Click Element   ${Cart_Button}

Verify Cart
    Element Should Be Visible    ${Checkout_Button}

Verify Cart Count
   [Arguments]    ${expected_count}
    ${actual_count}=    Get Text    ${Cart_Badge}
    Should Be Equal    ${actual_count}    ${expected_count}
    Capture Page Screenshot    cart_count_${actual_count}.png
Checkout
    [Arguments]    ${Firstname}    ${Lastname}    ${PostalCode}
    Click Element                    ${Checkout_Button}
    Wait Until Element Is Visible    ${FirstName_Field}    timeout=5s
    Log    กรอก Firstname: ${Firstname} ${Lastname} ${PostalCode}
    Input Text                       ${Firstname_Field}    ${Firstname}
    Input Text                       ${Lastname_Field}     ${Lastname}
    Input Text                       ${PostalCode_Field}   ${PostalCode}
    Click Element                    ${Continue_Button}
    Click Element                    ${Finish_Button}

Verify Order Complete
    Page Should Contain    Thank you for your order!
    Capture Page Screenshot    order_complete.png

Dropdown Sort
    [Arguments]    ${sort_option}
    Select From List By Value    ${Sort_Dropdown}    ${sort_option}
    Capture Page Screenshot      sort_${sort_option}.png

Checkout2
    [Arguments]    ${Firstname}    ${Lastname}    ${PostalCode}
    Click Element                    ${Checkout_Button}
    Wait Until Element Is Visible    ${FirstName_Field}    timeout=5s
    Log    กรอก Firstname: ${Firstname} ${Lastname} ${PostalCode}
    Input Text                       ${Firstname_Field}    ${Firstname}
    Input Text                       ${Lastname_Field}     ${Lastname}
    Input Text                       ${PostalCode_Field}   ${PostalCode}
    Click Element                    ${Continue_Button}

Verify Price Total
    ${item_text}=     Get Text    ${Item_Total}
    ${tax_text}=      Get Text    ${Tax}
    ${total_text}=    Get Text    ${Total}
    ${item_price}=    Get Regexp Matches    ${item_text}    \\d+\\.\\d+
    ${tax_price}=     Get Regexp Matches    ${tax_text}     \\d+\\.\\d+
    ${total_price}=   Get Regexp Matches    ${total_text}   \\d+\\.\\d+
    ${calculated}=    Evaluate    float(${item_price}[0]) + float(${tax_price}[0])
    Should Be Equal As Numbers    ${calculated}    ${total_price}[0]
    Log    ${item_price}[0] + ${tax_price}[0] = ${calculated} ตรงกับ Total ✅
    Capture Page Screenshot    price_total.png

Finish Order
    Click Element    ${Finish_Button}

Contact Success and Verify
    # Twitter
    Click Element    ${Twitter_Icon}
    Switch Window    NEW
    Wait Until Location Contains    x.com/saucelabs    timeout=10s
    Capture Page Screenshot    twitter.png
    Close Window
    Switch Window    MAIN

    # Facebook
    Click Element    ${Facebook_Icon}
    Switch Window    NEW
    Wait Until Location Contains    facebook.com/saucelabs    timeout=10s
    Capture Page Screenshot    facebook.png
    Close Window
    Switch Window    MAIN

    # LinkedIn
    Click Element    ${LinkedIn_Icon}
    Switch Window    NEW
    Wait Until Location Contains    linkedin.com/company/sauce-labs    timeout=10s
    Capture Page Screenshot    linkedin.png
    Close Window
    Switch Window    MAIN

    