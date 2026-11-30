require "rails_helper"

RSpec.describe Book, type: :model do
  subject(:book) { build(:book) }

  describe "validations" do
    it { is_expected.to validate_presence_of(:author) }
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:year) }
    it { is_expected.to validate_numericality_of(:year).only_integer.is_greater_than(0) }
  end

  describe "database columns" do
    it { is_expected.to have_db_column(:author).of_type(:string).with_options(null: false) }
    it { is_expected.to have_db_column(:name).of_type(:string).with_options(null: false) }
    it { is_expected.to have_db_column(:year).of_type(:integer).with_options(null: false) }
    it { is_expected.to have_db_column(:created_at).of_type(:datetime) }
    it { is_expected.to have_db_column(:updated_at).of_type(:datetime) }
  end

  describe "factory" do
    it "builds a valid record" do
      expect(build(:book)).to be_valid
    end

    it "persists a valid record" do
      expect(create(:book)).to be_persisted
    end
  end
end
