*** Settings ***
Documentation    Reusable keywords for the /breeds endpoint.
Library          RequestsLibrary
Library          Collections
Library          JSONLibrary
Library          ../libraries/BreedValidator.py
Resource         ../common/constants.resource

*** Keywords ***
the Cat Facts API is available at "${url}"
    Log    Target API: ${url}

the client sends a GET request to "/breeds" with limit "${limit}"
    ${response}=    Get Breeds With Limit    ${limit}
    Set Test Variable    ${RESPONSE}    ${response}

the response status code should be 200
    Response Status Code Should Be    ${RESPONSE}    200

the response Content-Type should be "application/json"
    Response Content Type Should Be JSON    ${RESPONSE}

the response body should contain a non-empty "data" array
    Response Body Should Contain Data Array    ${RESPONSE}

the "data" array should contain exactly ${count} objects
    Data Array Should Contain Exactly N Items    ${RESPONSE}    ${count}

the "per_page" field should match the requested limit
    Per Page Should Match Limit    ${RESPONSE}    ${VALID_LIMIT}

all breed objects should contain the required fields
    Validate Breeds Required Fields    ${RESPONSE}

the response status code should be 404
    Response Status Code Should Be    ${RESPONSE}    404

the response Content-Type header should be "application/json"
    Response Content Type Should Be JSON    ${RESPONSE}

the response body should contain a "message" field with the value "Not Found"
    Response Body Should Contain Message Field With Value    ${RESPONSE}    Not Found

the response body should contain a "code" field with the value 404
    Response Body Should Contain Code Field With Value    ${RESPONSE}    404

the response body should NOT contain any breed data array
    Response Body Should Not Contain Breed Data Array    ${RESPONSE}

the response status code should be 400
    Response Status Code Should Be    ${RESPONSE}    400

the response body should contain a descriptive error message about the limit parameter
    Response Body Should Contain Error About Limit Parameter    ${RESPONSE}

the response body should match the JSON Schema contract
    Validate Response Matches JSON Schema    ${RESPONSE}

all breed objects in "data" should contain the required fields
    Validate Breeds Required Fields    ${RESPONSE}

Get Breeds With Limit
    [Documentation]    Sends GET /breeds?limit=<value> and returns the response.
    [Arguments]         ${limit}
    Create Session      breeds_limit_session    ${BASE_URL}    verify=True
    ${headers}=         Create Dictionary    Content-Type=${CONTENT_TYPE}    Accept=${CONTENT_TYPE}
    ${params}=          Create Dictionary    limit=${limit}
    ${response}=        GET On Session    breeds_limit_session    url=${BREEDS}    headers=${headers}    params=${params}    expected_status=any
    RETURN              ${response}

Response Status Code Should Be
    [Documentation]    Asserts the HTTP response status code matches the expected value.
    [Arguments]         ${response}    ${expected_code}
    Should Be Equal As Strings    ${response.status_code}    ${expected_code}

Response Content Type Should Be JSON
    [Documentation]    Asserts the Content-Type header contains application/json.
    [Arguments]         ${response}
    Should Contain    ${response.headers['Content-Type']}    application/json

Response Body Should Contain Data Array
    [Documentation]    Asserts the response JSON contains a non-empty 'data' array.
    [Arguments]         ${response}
    ${body}=            Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    data
    ${data}=            Get From Dictionary    ${body}    data
    Should Not Be Empty    ${data}

Data Array Should Contain Exactly N Items
    [Documentation]    Asserts that the 'data' array contains exactly N items.
    [Arguments]         ${response}    ${expected_count}
    ${data}=            Get From Dictionary    ${response.json()}    data
    Length Should Be    ${data}    ${expected_count}

Per Page Should Match Limit
    [Documentation]    Asserts the 'per_page' field matches the requested limit.
    [Arguments]         ${response}    ${expected_limit}
    ${body}=            Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    per_page
    ${per_page}=        Get From Dictionary    ${body}    per_page
    Should Be Equal As Integers    ${per_page}    ${expected_limit}

Validate Breeds Required Fields
    [Documentation]    Uses the custom BreedValidator library to validate all breed objects.
    [Arguments]         ${response}
    ${data}=            Get From Dictionary    ${response.json()}    data
    All Breeds Should Contain Required Fields    ${data}

Response Body Should Contain Message Field With Value
    [Documentation]    Asserts the response body has a 'message' field matching the expected value.
    [Arguments]         ${response}    ${expected_message}
    ${body}=            Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    message
    ...    msg=Response body does not contain a 'message' field.
    ${actual}=          Get From Dictionary    ${body}    message
    Should Be Equal As Strings    ${actual}    ${expected_message}
    ...    msg=Expected message '${expected_message}' but got '${actual}'.

Response Body Should Contain Code Field With Value
    [Documentation]    Asserts the response body has a 'code' field matching the expected integer value.
    [Arguments]         ${response}    ${expected_code}
    ${body}=            Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${body}    code
    ...    msg=Response body does not contain a 'code' field.
    ${actual}=          Get From Dictionary    ${body}    code
    Should Be Equal As Integers    ${actual}    ${expected_code}
    ...    msg=Expected code '${expected_code}' but got '${actual}'.

Response Body Should Not Contain Breed Data Array
    [Documentation]    Asserts the response body does NOT contain a 'data' key (breed list absent).
    [Arguments]         ${response}
    ${body}=            Set Variable    ${response.json()}
    Dictionary Should Not Contain Key    ${body}    data
    ...    msg=Response body should NOT contain a 'data' field, but it does.

Response Body Should Contain Error About Limit Parameter
    [Documentation]    Asserts the response body contains an error message indicating
    ...                that the 'limit' parameter must be an integer.
    [Arguments]         ${response}
    ${body_str}=        Convert To String    ${response.json()}
    Should Contain    ${body_str}    For 'limit': Value must be an integer.
    ...    msg=Response body does not contain the expected error message: "For 'limit': Value must be an integer."

Validate Response Matches JSON Schema
    [Documentation]    Validates the full response body against the stored JSON Schema contract.
    [Arguments]         ${response}
    ${body}=            Set Variable    ${response.json()}
    Validate Json By Schema File    ${body}    data/json_schema.json

























