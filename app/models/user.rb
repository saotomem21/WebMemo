class User < ApplicationRecord
  # Devise のモジュール。最低限これくらいでいい
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :memos, dependent: :destroy
end
