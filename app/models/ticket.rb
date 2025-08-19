class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :creator, class_name: "User"
    
    has_many :ticket_assignees
    has_many :assignees, through: :ticket_assignees, source: :user
end