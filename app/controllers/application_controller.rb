class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :set_paper_trail_whodunnit
  include CanCan::ControllerAdditions

  rescue_from CanCan::AccessDenied do |e|
    redirect_to root_path, alert: e.message
  end
  
  private

  def set_paper_trail_whodunnit
    PaperTrail.request.whodunnit = current_user&.id if user_signed_in?
  end
  def user_for_paper_trail
    current_user&.id
  end
end
