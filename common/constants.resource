*** Settings ***
Documentation    Constants and global variables for the Cat Facts API test suite.

*** Variables ***
# ENDPOINTS
${BASE_URL}             https://catfact.ninja
${BREEDS}               /breeds

# HEADERS
${CONTENT_TYPE}         application/json

# TEST DATA
${VALID_LIMIT}          ${5}
${NEGATIVE_LIMIT}       -1
${INVALID_LIMIT}        abc
