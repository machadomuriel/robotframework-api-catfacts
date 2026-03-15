*** Settings ***
Documentation       Contract test for the GET /breeds endpoint.
...                 Validates that the full response body matches the defined
...                 JSON Schema contract stored in data/json_schema.json.

Resource            ../../resources/breeds.resource
Resource            ../../common/hooks.resource

Suite Setup         Ping Server
Suite Teardown      Teardown All Sessions

*** Test Cases ***
TC-004 – Validate Full Response Schema Contract For GET /breeds
    [Documentation]    Verifies that the response body from GET /breeds?limit=1
    ...                conforms to the JSON Schema contract that defines the API contract.
    ...                Any missing field, wrong data type or unexpected structure will
    ...                cause this test to fail, ensuring contract integrity.
    [Tags]             breeds    contract

    Given the Cat Facts API is available at "${BASE_URL}"
    When the client sends a GET request to "/breeds" with limit "1"
    Then the response status code should be 200
    And the response Content-Type should be "application/json"
    And the response body should match the JSON Schema contract
    And all breed objects in "data" should contain the required fields
