*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${BROWSER}    chrome
${URL}        https://www.amazon.com.br
${SEARCH_BOX}    id=twotabsearchtextbox
${SEARCH_BTN}    id=nav-search-submit-button

*** Test Cases ***
Caso de teste - Buscar Celulares na Amazon
    Acessar a pagina da amazon
    Pesquisar por celulares
    Validar o resultado

*** Keywords ***
Acessar a pagina da amazon
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window

Pesquisar por celulares
    Input Text    ${SEARCH_BOX}    celulares
    Click Element    ${SEARCH_BTN}

Validar o resultado
    Wait Until Page Contains    celular
    Capture Page Screenshot
