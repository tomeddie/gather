# frozen_string_literal: true

require "rails_helper"

describe CustomFields::Fields::UrlField do
  let(:field) { described_class.new(key: "foo") }

  describe "normalization" do
    it "should strip whitespace" do
      expect(field.normalize("  https://junk.com ")).to eq("https://junk.com")
    end

    it "should return nil for blank values" do
      expect(field.normalize(nil)).to be_nil
      expect(field.normalize("  ")).to be_nil
    end

    it "should add https:// when there is no scheme" do
      expect(field.normalize("PayPal.me/foo")).to eq("https://PayPal.me/foo")
    end

    it "should leave an existing scheme alone" do
      expect(field.normalize("http://junk.com")).to eq("http://junk.com")
      expect(field.normalize("HTTPS://junk.com")).to eq("HTTPS://junk.com")
    end
  end

  describe "value_input_param" do
    it "should return input_param hash" do
      expect(field.value_input_param { "bar" }).to eq(input_html: {value: "bar"})
    end
  end
end
