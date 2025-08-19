class UserProfile < ApplicationRecord
    belongs_to :user
    has_ancestry

    #validates :ancestry, allow_blank: true, format: { with: /\A[0-9/]*\z/ }

end
