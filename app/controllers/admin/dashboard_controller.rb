module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def tickets
      @q = Ticket.ransack(params[:q])
      @tickets = @q.result
                    .includes(:project, :creator, :assignees)
                    .order(created_at: :desc)

    end

    def analytics

      @users = User.search("*")
      puts "=============================================="
      puts params[:assignee_id]

      @sorted_tickets = Ticket.search("*", order: {created_at: :desc})
      @sorted_projects = Project.search("*", order: {created_at: :desc})
      @sorted_users = User.search("*", order: {created_at: :desc})

      @overdue_tickets = Ticket.search("*", where: {deadline: { lt: Time.current} })
      
      if params[:status].present?
        puts "==============================================status"
        @status_tickets = Ticket.search("*", where: {status: params[:status]})
        @status_tickets.inspect
        @status_tickets.each do |t|
          puts "hello"
        end
        puts "=============================================="
      else
        @status_tickets = []
      end

      if params[:assignee_id].present?
        puts "==============================================assign"
        @emails = User
        @tickets_by_assignee = TicketAssignee.search("*", where: {user_id: params[:assignee_id].to_i  })
        @tickets_by_assignee.each do |t|
          puts "hello"
        end
        puts "=============================================="
      else
        @tickets_by_assignee = []
      end
      
      if params[:q].present?
        @text_results = Ticket.search(params[:q], fields: [:name, :description])
      else
        @text_results = []
      end

      if params[:d_start].present? && params[:d_end].present?
        @deadline_tickets = Ticket.search("*", where: {
          deadline: {gte: params[:d_start], lte: params[:d_end]}
        })
      else
        @deadline_tickets = []
      end

    end
    
    private

    def sanitize_params
      params.permit(:status, :assignee_id, :q, :d_start, :d_end)
    end

    def require_admin!
      return if current_user&.admin?

      redirect_to projects_path, alert: "Not authorized"
    end

  end
end
