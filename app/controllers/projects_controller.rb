class ProjectsController < ApplicationController
    before_action :authenticate_user!
    before_action :set_project, only: %i[ show edit update destroy manage_members add_member remove_member board]
    after_action :add_user_self, only: [:create, :new] 
    #might need to change that when CanCan, but for now, it does the job
    #before_action :authorize_creator!, only: [:edit, :update, :destroy, :manage_members, :update_members]
    load_and_authorize_resource

    def index
        @projects = @projects.accessible_by(current_ability)
    end

    def show
    end

    def new 
        @project = current_user.created_projects.build
        #@project = Project.new(creator_id: current_user.id)
    end

    def create 
        @project = current_user.created_projects.build(project_params)
        if @project.save
            redirect_to @project, notice: "Project created successfully!"
        else
            render :new, status: :unprocessable_entity
        end
    end

    def edit
    end

    def update
        if @project.update(project_params)
            redirect_to @project, notice: "Updated!"
        else
            render :edit, status: unprocessable_entity
        end
    end

    # def delete
    #     puts "----------------------------------------------------------------"
    #     @project.destroy
    #     redirect_to projects_path, notice: "Deleted!"
    # end

    def destroy
        @project.destroy
        redirect_to projects_path, notice: "Deleted!"
    end

    def manage_members
        @users = User.where.not(id: @project.creator_id)
    end

    def add_user_self
        @project.users << current_user
    end

    def add_member
        @project.users << User.find(params[:member_id])
        redirect_to manage_members_project_path(@project), notice: "Member added!"
    end

    def remove_member
        @project.users.delete(User.find(params[:member_id]))
        redirect_to manage_members_project_path(@project), notice: "Member removed!"
    end

    def board
        query = params[:q].presence || "*"
        @tickets =
        Ticket.search(
            query,
            fields: [:name, :description],
            match: :word_start,                     # enables partial matches when you type
            where: { project_id: @project.id },
            page: params[:page],
            per_page: 20,
            order: { _score: :desc }
        )
    rescue Faraday::ConnectionFailed, Searchkick::Error
        # Fallback if search server is down (SQLite is case-insensitive with LIKE)
        q = "%#{params[:q]}%"
        @tickets = @project.tickets.accessible_by(current_ability).where("name LIKE ? OR description LIKE ?", q, q)
    end
    # def board
    #     @tickets = @project.tickets.includes(:assignees, :creator)
    #     #@ticket = @project.tickets.build
    #     @users = @project.users
    # end
    # if multi-select
    # def update_members

    #     @project.user_ids = params[:project][:user_ids].reject(&:blank?)#as the data will be coming from the multi_select form, Rails form helpers often insert a blank "" as the first element.
         
    #     redirect_to @project, notice: "Updated!"
    # end

    private

    def set_project
        @project = Project.find(params[:id])    
    end

    def authorize_creator
        unless @project.creator == current_user
            redirect_to projects_path, alert: "Not Authorized!"
        end
    end

    def project_params
        params.require(:project).permit(:name)
    end
end
