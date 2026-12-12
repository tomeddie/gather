# frozen_string_literal: true

module CustomFields
  module Fields
    class UrlField < TextualField
      def type
        :url
      end

      def normalize(value)
        value = value&.strip.presence
        return if value.nil?
        value.match?(%r{\A[a-z][a-z0-9+.-]*://}i) ? value : "https://#{value}"
      end

      protected

      def set_implicit_validations
        super
        validation[:url] = {host: extra_params[:host], allow_blank: true}
      end
    end
  end
end
