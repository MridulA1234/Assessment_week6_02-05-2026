*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource    ../auth/bearer_token.robot

Test Setup    Get Bearer Token

*** Test Cases ***
Add New Address
    [Documentation]  Test case to verify adding a new address for the shopper
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}


    ${payload}=  Create Dictionary
    ...  city=Bangalore
    ...  country=India
    ...  firstName=Mridul
    ...  lastName=Agarwal
    ...  phone=8740810000
    ...  state=KA
    ...  zoneId=ALPHA

    ${response}=  POST On Session  address_session   /shoppers/${SHOPPER_ID}/address  headers=${header}  json=${payload}
    Should Be Equal As Integers  ${response.status_code}  201

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

    ${address_id}=  Get From Dictionary  ${body}[data]  addressId


    Set Suite Variable    ${ADDRESS_ID}    ${address_id}

Get All Addresses
    [Documentation]  Test case to verify fetching all addresses for the shopper
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  address_session   /shoppers/${SHOPPER_ID}/address  headers=${header}
    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Update Address
    [Documentation]  Test case to verify updating an existing address using addressId
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...  city=Jaipur
    ...  country=India
    ...  firstName=Mridul
    ...  lastName=Agarwal
    ...  phone=8740810000
    ...  state=RJ
    ...  zoneId=ALPHA

    ${response}=  PUT On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}  json=${payload}
    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Get Address by addressId
    [Documentation]  Test case to verify fetching a specific address using addressId
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  GET On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}
    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Delete Address
    [Documentation]  Test case to verify deleting an existing address using addressId
    Create Session    address_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${response}=  DELETE On Session  address_session   /shoppers/${SHOPPER_ID}/address/${ADDRESS_ID}  headers=${header}
    Should Be Equal As Integers  ${response.status_code}  204

    Log To Console    Address with ID ${ADDRESS_ID} deleted successfully