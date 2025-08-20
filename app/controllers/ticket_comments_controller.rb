class TicketCommentsController < ApplicationController
    before_action :set_ticket

    def create
        @comment = @ticket.ticket_comments.build(comment_params)
        @comment.creator = current_user

        if @comment.save
            redirect_to project_ticket_path(@ticket.project, @ticket), notice: "comment created!"
        else
            redirect_to project_ticket_path(@ticket.project, @ticket), alert: "Failed to create comment"
        end
    end

    def destroy
        @comment = @ticket.ticket_comments.find(params[:id])
        if @comment.creator == current_user
            @comment.destroy
            redirect_to project_ticket_path(@ticket.project, @ticket), notice: "Comment deleted."
        else
            redirect_to project_ticket_path(@ticket.project, @ticket), alert: "You can only delete your own comments."
        end
    end

    private

    def set_ticket
        @ticket = Ticket.find(params[:ticket_id])
    end

    def comment_params
        params.require(:ticket_comment).permit(:content)
    end
end