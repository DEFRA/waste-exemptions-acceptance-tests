@backoffice @restore
Feature: Back office user restores a deregistered exemptions
  As an admin team user
  I need to restore a deregistered exemption
  So that I can correct any mistakes made when deregistering an exemption

   Background: Register an exemption
    Given I have a valid registration
      And I search for the registration
      And I view the registration details
   
  Scenario: Restore a deregistered individual exemption
    Given I "cease" an exemption
     When I restore the exemption
     Then each exemption on the site is "active"
      And I can see the change recorded on the change history page

  Scenario: Restore a deregistered registration
     Given I deregister a whole registration
      When I restore the registration
      Then the registration is "Active"
       And I can see the change recorded on the change history page

