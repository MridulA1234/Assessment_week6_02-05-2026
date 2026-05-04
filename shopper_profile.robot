*** Settings ***
Library  RequestsLibrary
Library  Collections
Resource  ../auth/bearer_token.robot

Test Setup  Get Bearer Token

*** Test Cases ***
Shopper Login
    Create Session    shopper_session    ${BASE_URL}  verify=False

    ${payload}=  Create Dictionary
    ...  email=${USER_EMAIL}
    ...  password=${USER_PASSWORD}
    ...  role=${USER_ROLE}

    ${response}=  POST On Session  shopper_session  /users/login  json=${payload}
    Should Be Equal As Integers    ${response.status_code}    200

    ${body}=  Set Variable  ${response.json()}

    ${fetch_email}=  Get From Dictionary    ${body}[data]    email
    Should Be Equal    ${fetch_email}    ${USER_EMAIL}

Find Shopper data by ShopperId

    Create Session    shopper_session    ${BASE_URL}  verify=False

    ${header}=  Create Dictionary  Authorization=Bearer ${token}
    ${response}=  GET On Session  shopper_session  /shoppers/${shopper_ID}  headers=${header}

    Should Be Equal As Integers    ${response.status_code}    200
    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}

Update the Shopper Details

    Create Session    shopper_session    ${BASE_URL}  verify=False
    ${header}=  Create Dictionary  Authorization=Bearer ${token}

    ${payload}=  Create Dictionary
    ...  city=Bengaluru
    ...  country=India
    ...  email=${USER_EMAIL}
    ...  firstName=Mridul
    ...  gender=MALE
    ...  lastName=Agarwal
    ...  password=Manav@12
    ...  phone=8740810000
    ...  state=KA
    ...  zoneId=ALPHA

    ${response}=  PATCH On Session  shopper_session  /shoppers/${SHOPPER_ID}  headers=${header}  json=${payload}

    Should Be Equal As Integers  ${response.status_code}  200

    ${body}=  Set Variable  ${response.json()}
    Log To Console    ${body}