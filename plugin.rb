# frozen_string_literal: true

# name: discourse-16aa-qualifications
# about: Visual roster of qualifications for 16AA members
# version: 0.9.4
# authors: Codex & Darojax
# url: https://github.com/16aarapidreactionforce/discourse-16aa-qualifications

enabled_site_setting :sixteen_aa_qualifications_enabled
add_admin_route "sixteen_aa_qualifications.admin.title", "16aa-qualifications"

register_asset "stylesheets/common/qualifications.scss"
# register_asset "stylesheets/mobile/qualifications.scss"

register_svg_icon "id-card-clip"
require_relative "lib/engine"

after_initialize do
  # Asset builds boot with SKIP_DB_AND_REDIS=1 and blank settings; seeding then would
  # replace the saved config with the defaults, or crash if there is no database.
  ::Discourse16aaQualifications::ConfigSeeder.seed_if_needed! unless GlobalSetting.skip_db?

  Discourse::Application.routes.append do
    get "/qualifications" => "discourse_16aa_qualifications/qualifications#index"
    get "/qualifications.json" => "discourse_16aa_qualifications/qualifications#index", defaults: { format: :json }
    get "/admin/plugins/16aa-qualifications/config.json" =>
          "discourse_16aa_qualifications/admin/config#show"
    put "/admin/plugins/16aa-qualifications/config" =>
          "discourse_16aa_qualifications/admin/config#update"
    post "/admin/plugins/16aa-qualifications/config/reset" =>
           "discourse_16aa_qualifications/admin/config#reset"
  end

  schedule_roster_refresh = ->(force = false) do
    ::Discourse16aaQualifications::RosterCache.schedule_refresh!(force: force)
  end

  if !GlobalSetting.skip_db? && ::Discourse16aaQualifications::RosterCache.fetch.blank?
    schedule_roster_refresh.call(true)
  end

  DiscourseEvent.on(:user_badge_granted) { schedule_roster_refresh.call }
  DiscourseEvent.on(:user_badge_revoked) { schedule_roster_refresh.call }
  DiscourseEvent.on(:user_added_to_group) { schedule_roster_refresh.call }
  DiscourseEvent.on(:user_removed_from_group) { schedule_roster_refresh.call }
  DiscourseEvent.on(:group_created) { schedule_roster_refresh.call }
  DiscourseEvent.on(:group_destroyed) { schedule_roster_refresh.call }
  DiscourseEvent.on(:group_updated) { schedule_roster_refresh.call }
  DiscourseEvent.on(:user_destroyed) { schedule_roster_refresh.call }
  DiscourseEvent.on(:user_updated) { schedule_roster_refresh.call }

  DiscourseEvent.on(:site_setting_changed) do |name, _old_value, _new_value|
    if name.to_s.start_with?("sixteen_aa_qualifications_")
      schedule_roster_refresh.call
    end
  end
end
