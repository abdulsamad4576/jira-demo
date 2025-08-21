class Ticket < ApplicationRecord
    belongs_to :project
    belongs_to :creator, class_name: "User"
    
    has_many :ticket_assignees
    has_many :assignees, through: :ticket_assignees, source: :user

    after_commit :notify_assignees_async, on: :create
    has_paper_trail
    searchkick callbacks: :async, word_start: [:name, :description]

    has_many :ticket_comments, dependent: :destroy
    
    enum :status, to_do: 0, in_progress: 1, done: 2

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

    def update_status_from_assignees
        return if ticket_assignees.empty?

        if ticket_assignees.all?(&:to_do?)
            update!(status: :to_do)
        elsif ticket_assignees.all?(&:done?)
            update!(status: :done)
        else
            update!(status: :in_progress)
        end
    end
    def self.ransackable_attributes(_auth_object = nil)
        %w[id name description status ticket_type deadline created_at updated_at project_id creator_id]
    end

    def self.ransackable_associations(_auth_object = nil)
        %w[project creator assignees ticket_assignees]
    end    
    private
        
    def notify_assignees_async
        return if assignees.empty?
        puts "Inside the ticket model, calling the job now..."
        TicketAssigneeNotificationJob.perform_later(id)
    end
end