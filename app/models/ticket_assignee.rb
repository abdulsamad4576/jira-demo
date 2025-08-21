class TicketAssignee < ApplicationRecord
    belongs_to :user
    belongs_to :ticket
    has_paper_trail
    enum :status, to_do: 0, in_progress: 1, done: 2

    after_save :update_status_of_ticket

    private

    def update_status_of_ticket
        ticket.update_status_from_assignees
    end
end