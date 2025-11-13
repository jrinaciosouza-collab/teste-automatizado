*** Settings ***
Documentation    Teste exemplo: pesquisar celulares na Amazon
Library          SeleniumLibrary
Suite Setup      Abrir Navegador Na Home


*** Variables ***
${BROWSER}       chrome
${URL}           https://www.amazon.com.br
${SEARCH_BOX}    id=twotabsearchtextbox
${SEARCH_BTN}    id=nav-search-submit-button
${RESULTS_SLOT}  css=div.s-main-slot

*** Test Cases ***
Caso de teste Exemplo
    [Documentation]    Abre a Amazon, pesquisa por "celulares" e valida resultado
    Pesquisar por celulares
    Validar o resultado

*** Keywords ***
Abrir Navegador Na Home
    Open Browser    ${URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Timeout    10s

Pesquisar por celulares
    Wait Until Element Is Visible    ${SEARCH_BOX}    10s
    Input Text    ${SEARCH_BOX}    celulares
    Click Element  ${SEARCH_BTN}
    # Alternativa: Press Keys ${SEARCH_BOX} ENTER

Validar o resultado
    Wait Until Element Is Visible    ${RESULTS_SLOT}    15s
    Page Should Contain Element      ${RESULTS_SLOT}
    # Verificação adicional: garantir que exista texto relacionado
    Page Should Contain    celular    # procura a palavra 'celular' na página de resultados
