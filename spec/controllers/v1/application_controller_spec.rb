# frozen_string_literal: true

require_relative '../../spec_helper'
require 'rack/test'
require_relative '../../../app/controllers/v1/application_controller'

RSpec.describe ApplicationController do
  include Rack::Test::Methods

  def app
    described_class
  end

  before do
    header 'Host', 'localhost'
  end

  %w[/ /v1 /v1/].each do |path|
    it "redirects #{path} to the project site" do
      get path

      expect(last_response.status).to eq(302)
      expect(last_response.location).to eq('https://customtwemoji.blakegearin.com')
    end
  end

  it 'returns a JSON 404 for an unknown endpoint' do
    get '/v1/does_not_exist'

    expect(last_response.status).to eq(404)
    body = JSON.parse(last_response.body)
    expect(body['success']).to be false
    expect(body['message']).to eq('Endpoint not found')
  end
end
