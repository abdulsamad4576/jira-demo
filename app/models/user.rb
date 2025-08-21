class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  #relation with UserProfile, 1 to 1
  has_one :user_profile, dependent: :destroy#use delete_all if error


  #relation with projects
  has_many :created_projects, class_name: "Project", foreign_key: "creator_id"
  #relation with Project, M to N
  has_many :project_members
  has_many :projects, through: :project_members

  #relation with tickets
  has_many :created_tickets, class_name: "Ticket", foreign_key: :creator_id
  #relation with tickets, M to N
  has_many :ticket_assignees
  has_many :assigned_tickets, through: :ticket_assignees, source: :ticket
  

  enum :role, member: 0, manager: 1, admin: 2

  searchkick word_start: [:email, :name]
  #for elastic search
  def search_data
    {
      name: user_profile&.name,
      email: email,
      role: role,
      project_ids: projects.pluck(:id),
      ticket_ids: assigned_tickets.pluck(:id),
      created_at: created_at
    }
  end

  #whenever user is created on signup, its corresponding UserProfile is generated
  after_create :automatically_generate_profile
  def self.ransackable_attributes(_ = nil)
    %w[id email created_at updated_at role]
  end

  def self.ransackable_associations(_ = nil)
    %w[user_profile projects created_projects assigned_tickets]
  end
  private

  def automatically_generate_profile
    create_user_profile!#has_one :user_profile means Rails gives your User instance a method create_user_profile!
  end

end
