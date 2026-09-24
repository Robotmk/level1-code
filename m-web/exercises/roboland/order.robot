*** Settings ***
Documentation  This suite tests the point of sale application in the Roboland theme park.
Resource   ./Resources/BrowserCommon.resource
 
Suite Setup  Browser Initialization  ${URL}
 
*** Variables ***
 
${URL}       # get your demo instance at https://demo.robotmk.org/
 
 
*** Test Cases ***

# -> Before the test starts, make sure that the application gets reset (use the test setup for this)

Order Arrives At Booth
    # -> Use the keyword "Open Booth" to open the order booth
    Open Booth  ...
    
    # -> Use the keyword "Order item" which tales the item to order as argument.
    # Order a classic burger and large fries.
    # Order Item
    # Order Item

    Submit Order
    
    # -> Use the keyword "Check Receipt" to verify that both items are shown and the total price is 10,80 €
    Check Receipt
    
    # -> Use the keyword "Open Booth" to open the burger booth
    Open Booth  ...

    # -> Use the keyword "Check Booth Queue" to test for both items
    Check Booth Queue
 
   
*** Keywords ***
 
Open Booth
    # -> complete
    No Operation

Order Item
    # -> complete
    No Operation

Submit Order
    # -> complete
    No Operation

Check Receipt
    # -> complete
    No Operation
    # (The Receipt can be closed with a click anywhere)

Check Booth Queue    
    # -> complete
    No Operation