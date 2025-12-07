require "rails_helper"

RSpec.describe "Memos", type: :request do
  describe "GET /memos" do
    context "when not signed in" do
      it "redirects to the login page" do
        get memos_path

        expect(response).to have_http_status(:found)
        expect(response).to redirect_to new_user_session_path
      end
    end

    context "when signed in" do
      let(:user) { User.create!(email: "user1@example.com", password: "password") }
      let(:other_user) { User.create!(email: "user2@example.com", password: "password") }

      before do
        Memo.create!(title: "my memo", body: "body1", user: user)
        Memo.create!(title: "other memo", body: "body2", user: other_user)
      end

      it "shows only the signed-in user's memos" do
        sign_in user

        get memos_path

        expect(response).to have_http_status(:ok)
        expect(response.body).to include "my memo"
        expect(response.body).not_to include "other memo"
      end
    end
  end
end
