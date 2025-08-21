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

    private

    def require_admin!
      return if current_user&.admin?

      redirect_to projects_path, alert: "Not authorized"
    end
  end
end
