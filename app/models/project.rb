class Project < ApplicationRecord
    belongs_to :creator, class_name: "User"
    has_many :project_members, dependent: :destroy
    has_many :users, through: :project_members

    has_many :tickets#
end