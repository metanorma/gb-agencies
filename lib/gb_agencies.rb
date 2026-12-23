require "gb_agencies/version"
require "gb_agencies/gb_agencies"

module GbAgencies
  # Ractor contract (gb-agencies#35): the lookup tables are read-only data
  # loaded once, deep-frozen and made shareable at load time; a non-main
  # Ractor reads them directly. Idempotent; must run in the main Ractor
  # (after load, before workers spawn) and asserts the tables are shareable.
  def self.publish_ractor_state!
    return true unless defined?(Ractor)

    unless Ractor.current == Ractor.main
      raise Ractor::IsolationError,
            "GbAgencies.publish_ractor_state! must run in the main Ractor"
    end

    Agencies.share_ractor_tables!
  end
end
