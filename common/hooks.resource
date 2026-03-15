*** Settings ***
Documentation    Suite-level setup and teardown keywords.
Library          RequestsLibrary
Resource         constants.resource

*** Keywords ***
Ping Server
    [Documentation]    Verifies the API is reachable before running the suite.
    Create Session      ping_session    ${BASE_URL}    verify=True
    ${response}=        GET On Session    ping_session    url=/
    Should Be Equal As Strings    ${response.status_code}    200

Teardown All Sessions
    [Documentation]    Cleans up all open HTTP sessions after the suite finishes.
    Delete All Sessions
