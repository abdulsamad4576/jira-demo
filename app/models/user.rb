class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable


  has_one :user_profile, dependent: :destroy

  after_create :automatically_generate_profile

  private

  def automatically_generate_profile
    create_user_profile!#has_one :user_profile means Rails gives your User instance a method create_user_profile!
  end
end
