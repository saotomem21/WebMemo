class AddUserToMemos < ActiveRecord::Migration[7.1]
  def change
    # すでに user_id があるなら何もしない
    unless column_exists?(:memos, :user_id)
      add_reference :memos, :user, null: false, foreign_key: true
    end
  end
end
