class TicketAssignee < ApplicationRecord
    belongs_to :user
    belongs_to :ticket
    has_paper_trail
end