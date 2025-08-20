class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :creator, class_name: "User"
    
    has_many :ticket_assignees
    has_many :assignees, through: :ticket_assignees, source: :user

    after_commit :notify_assignees_async, on: :create
    has_paper_trail
    searchkick callbacks: :async, word_start: [:name, :description]

    has_many :ticket_comments, dependent: :destroy
    
    #for elastic search
    def search_data
        {
            name: name,
            description: description,
            project_id: project_id,
            status: status,
            ticket_type: ticket_type,
            deadline: deadline,
            assignee_ids: assignees.ids,
            creator_id: creator_id,
            created_at: created_at
        }
    end

    private
        
    def notify_assignees_async
        return if assignees.empty?
        puts "Inside the ticket model, calling the job now..."
        TicketAssigneeNotificationJob.perform_later(id)
    end
end