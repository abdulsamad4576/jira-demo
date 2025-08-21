class TicketAssigneesController < ApplicationController
  before_action :set_ticket

  def update
    @ticket_assignee = @ticket.ticket_assignees.find(params[:id])

    if @ticket_assignee.user == current_user && @ticket_assignee.update(ticket_assignee_params)
      @ticket.update_status_from_assignees
      redirect_to project_ticket_path(@ticket.project, @ticket), notice: "Status updated"
    else
      redirect_to project_ticket_path(@ticket.project, @ticket), alert: "Not allowed"
    end
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:ticket_id])
  end

  def ticket_assignee_params
    params.require(:ticket_assignee).permit(:status)
  end
end
