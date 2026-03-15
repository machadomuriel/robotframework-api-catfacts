*** Settings ***
Documentation       Happy path test for the GET /breeds endpoint.
...                 Verifies that the endpoint returns a successful response
...                 with valid breed data when called with a valid limit parameter.

Resource            ../../resources/breeds.resource
Resource            ../../common/hooks.resource

Suite Setup         Ping Server
Suite Teardown      Teardown All Sessions

*** Test Cases ***
TC-001 – Retrieve Breeds With A Valid Limit Parameter
    [Documentation]    Verifies that GET /breeds with a valid limit returns the correct
    ...                number of results and that all breed objects are well-formed.
    [Tags]             breeds    happy_path

    Given the Cat Facts API is available at "${BASE_URL}"
    When the client sends a GET request to "/breeds" with limit "${VALID_LIMIT}"
    Then the response status code should be 200
    And the response Content-Type should be "application/json"
    And the response body should contain a non-empty "data" array
    And the "data" array should contain exactly ${VALID_LIMIT} objects
    And the "per_page" field should match the requested limit
    And all breed objects should contain the required fields
