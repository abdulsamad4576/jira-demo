class TicketsController < ApplicationController
    before_action :set_project


    def create
        @project = Project.find(params[:project_id])
        @ticket = @project.tickets.build(ticket_params)
        puts "------------------------"
        puts ticket_params
        puts @ticket.inspect
        @ticket.creator = current_user
        puts "------------------------"
        if @ticket.save
            redirect_to board_project_path(@project), notice: "Ticket created!"
        else
            redirect_to board_project_path(@project), alert: "Could not create ticket."
        end
    end

    private

    def set_project
        @project = Project.find(params[:project_id])
    end

    def ticket_params
        params.require(:ticket).permit(:name, :description, :status, :ticket_type, :deadline, assignee_ids: [])
    end
end