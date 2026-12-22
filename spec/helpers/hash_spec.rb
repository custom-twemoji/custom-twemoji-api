# frozen_string_literal: true

require_relative '../spec_helper'
require_relative '../../app/helpers/hash'

RSpec.describe Hash do
  describe '#symbolize_keys' do
    it 'converts string keys to symbols' do
      result = { 'a' => 1, 'b' => 2 }.symbolize_keys

      expect(result).to eq(a: 1, b: 2)
    end

    it 'leaves already-symbol keys as symbols' do
      result = { a: 1 }.symbolize_keys

      expect(result).to eq(a: 1)
    end

    it 'leaves values untouched' do
      result = { 'a' => { 'nested' => 1 } }.symbolize_keys

      expect(result[:a]).to eq('nested' => 1)
    end

    it 'returns an empty hash for an empty hash' do
      expect({}.symbolize_keys).to eq({})
    end
  end
end
