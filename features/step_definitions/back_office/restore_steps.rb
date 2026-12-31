# frozen_string_literal: true

When("I restore the exemption") do
  @world.bo.dashboard_page.admin_menu.home_page.click
  @world.bo.dashboard_page.submit(search_term: @world.last_reg_no)
  find_link("View details").click
  @world.bo.registration_details_page.sites.click
  @world.bo.sites_page.sites.first.exemptions_link.click
  @world.bo.exemptions_page.restore_ex_links.first.click
  @change_reason = "Restored by user, deregistration was a mistake"
  @world.bo.restore_page.submit(
    reason: @change_reason
  )
  @world.bo.registration_details_page.sites.click
  @updated_detail = "Restored #{@exemption_number}"
end

When("I restore the registration") do
  @world.bo.dashboard_page.admin_menu.home_page.click
  @world.bo.dashboard_page.submit(search_term: @world.last_reg_no)
  find_link("View details").click
  @world.bo.registration_details_page.restore_registration.click
  @change_reason = "Restored by user, deregistration was a mistake"
  @world.bo.restore_page.submit(
    reason: @change_reason
  )
  @updated_detail = "Restored registration"
end

Then("the registration is {string}") do |status|
  @world.bo.dashboard_page.admin_menu.home_page.click
  @world.bo.dashboard_page.submit(search_term: @world.last_reg_no)
  find_link("View details").click
  expect(@world.bo.registration_details_page.status).to have_text(status)
end
