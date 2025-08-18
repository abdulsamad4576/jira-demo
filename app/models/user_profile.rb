class UserProfile < ApplicationRecord
    belongs_to :user
    has_ancestry
end
