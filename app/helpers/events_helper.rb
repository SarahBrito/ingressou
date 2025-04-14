module EventsHelper
  def translated_event_status(status)
    I18n.t("activerecord.attributes.event.status.#{status}")
  end
end
