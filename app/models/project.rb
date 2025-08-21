class Project < ApplicationRecord
    belongs_to :creator, class_name: "User"
    has_many :project_members, dependent: :destroy
    has_many :users, through: :project_members

    has_many :tickets#
    searchkick word_start: [:name]

    def search_data
        {
            name: name,
            creator_id: creator_id,
            user_ids: users.pluck(:id),
            created_at: created_at
        }
    end

    def self.ransackable_attributes(_ = nil)
        %w[id name created_at updated_at]
    end
end