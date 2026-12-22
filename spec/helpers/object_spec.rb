# frozen_string_literal: true

require_relative '../spec_helper'
require_relative '../../app/helpers/object'

RSpec.describe Object do
  describe '#blank?' do
    it 'is true for nil' do
      expect(nil.blank?).to be true
    end

    it 'is true for an empty string' do
      expect(''.blank?).to be true
    end

    it 'is true for an empty array' do
      expect([].blank?).to be true
    end

    it 'is true for an empty hash' do
      expect({}.blank?).to be true
    end

    it 'is false for a non-empty string' do
      expect('a'.blank?).to be false
    end

    it 'is true for false, since it does not respond to empty?' do
      expect(false.blank?).to be true
    end

    it 'is false for true' do
      expect(true.blank?).to be false
    end
  end

  describe '#present?' do
    it 'is the inverse of blank?' do
      expect(''.present?).to be false
      expect('a'.present?).to be true
    end
  end

  describe '#presence' do
    it 'returns self when present' do
      expect('a'.presence).to eq('a')
    end

    it 'returns nil when blank' do
      expect(''.presence).to be_nil
      expect(nil.presence).to be_nil
    end
  end
end
