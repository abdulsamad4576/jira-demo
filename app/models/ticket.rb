class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :creator, class_name: "User"
    
    has_many :ticket_assignees
    has_many :assignees, through: :ticket_assignees, source: :user

    after_commit :notify_assignees_async, on: :create

    private

    def notify_assignees_async
        return if assignees.empty?
        puts "Inside the ticket model, calling the job now..."
        TicketAssigneeNotificationJob.perform_later(id)
    end
end