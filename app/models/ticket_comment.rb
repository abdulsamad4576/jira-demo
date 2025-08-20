class TicketComment < ApplicationRecord
    belongs_to :creator, class_name: "User"
    belongs_to :ticket
    validates :content, presence: true
end