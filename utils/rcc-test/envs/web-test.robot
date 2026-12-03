*** Settings ***
Documentation       Simple web robot to verify the RCC web environment.
...                 Opens the Robotmk blog post about Robot Framework secret variables in Chrome.
Library             Browser


*** Variables ***
${URL}              https://www.robotmk.org/en/blog/secretvars/
${HEADLESS}         True


*** Test Cases ***
Open Robotmk Blog About Secret Variables
    New Browser    chromium    headless=${HEADLESS}
    New Page    ${URL}
    Get Title    contains    Secret Variables
    Get Text    h1    contains    Secret Variables
    Take Screenshot
    [Teardown]    Close Browser    ALL
