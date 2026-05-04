*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Add Product to Wishlist
    [Documentation]  Test case to verify adding a product to the shopper's wishlist
    Create Session    wishlist_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...  productId=156
    ...  quantity=1

    ${response}=  POST On Session  wishlist_session   /shoppers/${SHOPPER_ID}/wishlist  headers=${header}  json=${payload}
    Should Be Equal As Integers  ${response.status_code}  201

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

    ${product_id}=  Get From Dictionary  ${body}[data]  productId

    Set Suite Variable    ${WISHLIST_PRODUCT_ID}    ${product_id}

Get Products in Wishlist
    [Documentation]  Test case to verify fetching products in the shopper's wishlist
    Create Session    wishlist_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  wishlist_session   /shoppers/${SHOPPER_ID}/wishlist  headers=${header}
    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Delete Product from Wishlist
    [Documentation]  Test case to verify deleting a product from the shopper's wishlist using productId
    Create Session    wishlist_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  DELETE On Session  wishlist_session   /shoppers/${SHOPPER_ID}/wishlist/${WISHLIST_PRODUCT_ID}  headers=${header}
    Should Be Equal As Integers  ${response.status_code}  204