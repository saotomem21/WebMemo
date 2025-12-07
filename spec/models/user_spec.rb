require "rails_helper"

RSpec.describe User, type: :model do
  it "has many memos" do
    user = User.create!(email: "test@example.com", password: "password")
    memo1 = Memo.create!(title: "memo1", body: "body1", user: user)
    memo2 = Memo.create!(title: "memo2", body: "body2", user: user)

    expect(user.memos).to include(memo1, memo2)
  end
end
