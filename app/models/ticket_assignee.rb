class TicketAssignee < ApplicationRecord
    belongs_to :user
    belongs_to :ticket
    has_paper_trail
    enum :status, to_do: 0, in_progress: 1, done: 2

    after_save :update_status_of_ticket

    searchkick

    def search_data
        {
            ticket_id: ticket_id,
            user_id: user_id,
            user_email: user.email,
            ticket_name: ticket.name,
            status: status,
            deadline: ticket.deadline
        }
    end
    private

    def update_status_of_ticket
        ticket.update_status_from_assignees
    end
end