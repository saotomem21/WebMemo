require "rails_helper"

RSpec.describe Memo, type: :model do
  it "belongs to a user" do
    user = User.create!(email: "test@example.com", password: "password")
    memo = Memo.create!(title: "title", body: "body", user: user)

    expect(memo.user).to eq user
  end
end
