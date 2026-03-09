*** Settings ***
Library           SeleniumLibrary


*** Variables ***
${URL}            https://abhigyank.github.io/To-Do-List/
${INPUT_FIELD}    id=new-task
${ADD_BUTTON}     xpath=//button[i[text()='add']]
${TAB_ADD}        xpath=//a[@href="#add-item"]
${TAB_TODO}       xpath=//a[@href="#todo"]
${TAB_COMPLETED}  xpath=//a[@href="#completed"]

*** Test Cases ***
TC-01 Add Item Successfully
    [Documentation]    To verify that system allow to add Item successfully ตรวจสอบการเพิ่มรายการใหม่ปกติ
    Open Browser TodoList
    Add New Task    Buy Milk
    Switch To Tab   ${TAB_TODO}
    Page Should Contain    Buy Milk
    [Teardown]    Close Browser

TC-02 Mark Task As Completed
    [Documentation]    To verify that system sent marked task from To-Do to Completed ตรวจสอบการย้ายรายการจาก To-Do ไปยัง Completed
    Open Browser TodoList
    Add New Task    Exercise
    Switch To Tab   ${TAB_TODO}
    Click Element   //input[@class='mdl-checkbox__input']
    Switch To Tab   ${TAB_COMPLETED}
    Element Should Contain    id=completed    Exercise
    [Teardown]    Close Browser

TC-03 Add Empty Task
    [Documentation]    To verify that system does not allow to add item with empthy ตรวจสอบว่าไม่สามารถเพิ่มรายการว่างได้ (Negative Case)
    Open Browser TodoList
    Add New Task    ${EMPTY}
    Switch To Tab   ${TAB_TODO}
    Element Should Not Be Visible    xpath=//span[@class="mdl-list__item-primary-content"]
    [Teardown]    Close Browser

TC-04 Delete Task From To-Do
    [Documentation]    Tp verify that system can delete task From To Doตรวจสอบการลบรายการออกจากหน้า To-Do
    Open Browser TodoList
    Add New Task    Delete Me
    Switch To Tab   ${TAB_TODO}
    Click Button    xpath=//button[text()='Delete']
    Page Should Not Contain    Delete Me
    [Teardown]    Close Browser

TC-05 Verify Completed Items Count And Content
    [Documentation]    ทดสอบว่าเมื่อเลือก Complete 2 จาก 3 รายการ หน้า Completed ต้องแสดงแค่ 2
    # 1. Add 3 item
    Open Browser TodoList
    Add New Task    Item 1
    Add New Task    Item 2
    Add New Task    Item 3
    
    # 2. Go to To-Do tab and tick complete 2 items 
    Switch To Tab   ${TAB_TODO}
    Click Element    xpath=(//input[@class='mdl-checkbox__input'])[1]
    Click Element    xpath=(//input[@class='mdl-checkbox__input'])[1]
    
    # 3. Go to Completed tab
    Switch To Tab   ${TAB_COMPLETED}

    # 4. Verify items lists
    ${count}=    Get Element Count    xpath=//ul[@id="completed"]/li
    Should Be Equal As Integers    ${count}    2  
    
    # 5. Verify item 3 doesn't display on compeeted tab
    Element Should Not Contain    id=completed    Item 3
    [Teardown]    Close Browser
    
  



*** Keywords ***
Open Browser TodoList
    Open Browser    ${URL} 
    Maximize Browser Window
    Set Selenium Speed    0.5 seconds

Add New Task
    [Arguments]    ${task_name}
    Input Text      ${INPUT_FIELD}    ${task_name}
    Click Button    ${ADD_BUTTON}

Switch To Tab
    [Arguments]    ${tab_locator}
    Click Element    ${tab_locator}
    Sleep    1s  

Return To Add Item Tab
    Click Element    ${TAB_ADD}