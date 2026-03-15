*** Settings ***
Documentation       Unhappy path tests for the GET /breeds endpoint.
...                 Verifies the API behaviour when invalid values are supplied
...                 for the "limit" query parameter: negative integers and non-numeric strings.

Resource            ../../resources/breeds.resource
Resource            ../../common/hooks.resource

Suite Setup         Ping Server
Suite Teardown      Teardown All Sessions

*** Test Cases ***
TC-002 – Send a negative value as limit parameter
    [Documentation]    Verifies that sending a negative integer as the limit value
    ...                causes the API to return a 404 response with a structured error
    ...                body containing a 'message' and 'code' field, and no breed data array.
    [Tags]             breeds    unhappy_path    negative

    Given the Cat Facts API is available at "${BASE_URL}"
    When the client sends a GET request to "/breeds" with limit "${NEGATIVE_LIMIT}"
    Then the response status code should be 404
    And the response Content-Type header should be "application/json"
    And the response body should contain a "message" field with the value "Not Found"
    And the response body should contain a "code" field with the value 404
    And the response body should NOT contain any breed data array

TC-003 – Send a non-numeric value as limit parameter
    [Documentation]    Verifies that passing a non-numeric string as the limit value
    ...                causes the API to return a 400 response with a descriptive error
    ...                message about the 'limit' parameter, and no breed data array.
    [Tags]             breeds    unhappy_path    negative

    Given the Cat Facts API is available at "${BASE_URL}"
    When the client sends a GET request to "/breeds" with limit "${INVALID_LIMIT}"
    Then the response status code should be 400
    And the response Content-Type header should be "application/json"
    And the response body should contain a descriptive error message about the limit parameter
    And the response body should NOT contain any breed data array
