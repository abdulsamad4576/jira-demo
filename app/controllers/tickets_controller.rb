class TicketsController < ApplicationController
    before_action :set_project
    #before_action :authorize_destroy, only: [:destroy]
    before_action :set_ticket, only: [:show, :update, :edit, :destroy]

    def new
        @ticket = @project.tickets.build
    end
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

    def update
        if @ticket.update(ticket_params)
        redirect_to board_project_path(@project), notice: "Ticket updated!"
        else
        render :edit, status: :unprocessable_entity
        end
    end

    def destroy
        @ticket = @project.tickets.find(params[:id])
        @ticket.destroy
        redirect_to board_project_path(@project), notice: "Ticket deleted."
    end

    private

    def set_project
        @project = Project.find(params[:project_id])
    end

    def ticket_params
        params.require(:ticket).permit(:name, :description, :status, :ticket_type, :deadline, assignee_ids: [])
    end

    def set_ticket
        @ticket = @project.tickets.find(params[:id])
    end
    # leave authorizing for now
    # def authorize_destroy
    #     unless 
    # end
end