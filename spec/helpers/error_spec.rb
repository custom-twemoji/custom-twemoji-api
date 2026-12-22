# frozen_string_literal: true

require_relative '../spec_helper'
require_relative '../../app/helpers/error'

RSpec.describe CustomTwemojiApiError do
  it 'is a StandardError' do
    expect(described_class.ancestors).to include(StandardError)
  end

  it 'exposes the status code it was created with' do
    error = described_class.new(404)

    expect(error.status_code).to eq(404)
  end

  it 'still behaves like a normal error when raised' do
    expect { raise described_class, 500 }.to raise_error(described_class)
  end
end
