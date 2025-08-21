class Project < ApplicationRecord
    belongs_to :creator, class_name: "User"
    has_many :project_members, dependent: :destroy
    has_many :users, through: :project_members

    has_many :tickets#

    def self.ransackable_attributes(_ = nil)
        %w[id name created_at updated_at]
    end
end