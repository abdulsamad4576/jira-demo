class TicketsController < ApplicationController
    before_action :set_project
    #before_action :authorize_destroy, only: [:destroy]
    before_action :set_ticket, only: [:show, :update, :edit, :destroy]
    load_and_authorize_resource
    
    def new
        #@project = Project.find(params[:project_id])
        @ticket = @project.tickets.build
        puts "IN NEW", 
        @ticket.inspect
    end

    def create
        #@project = Project.find(params[:project_id])
        @ticket = @project.tickets.build(ticket_params)
        puts "------------------------"
        puts ticket_params
        puts @ticket.inspect
        puts @ticket.ticket_assignees.inspect
        puts "hey",@ticket.id
        @ticket.creator = current_user
        # @ticket.ticket_assignees.update_all(ticket_id: @ticket.id)
        # @ticket.ticket_assignees.update_all(status: @ticket.status)  
        # @ticket.ticket_assignees.each do |a|
        #     puts a
        # end

        puts "------------------------"
        if @ticket.save
            @ticket.ticket_assignees.update_all(status: @ticket.status)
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
        params.require(:ticket).permit(:name, :description, :id, :status, :ticket_type, :deadline, assignee_ids: [])
    end

    def set_ticket
        @ticket = @project.tickets.find(params[:id])
    end
    # leave authorizing for now
    # def authorize_destroy
    #     unless 
    # end
end