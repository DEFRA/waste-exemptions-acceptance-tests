# frozen_string_literal: true

require_relative "sections/admin_menu_section"

class RestorePage < BasePage

  section(:admin_menu_section, AdminMenuSection, AdminMenuSection::SELECTOR)

  element(:restore_reason, "#restore-exemptions-form-message-field")

  def submit(args = {})
    restore_reason.set(args[:reason]) if args.key?(:reason)
    submit_button.click
  end

end
