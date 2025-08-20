class TicketMailer < ApplicationMailer
  default from: Rails.application.credentials.dig(:gmail, :user_name)

  def assigned_notification(ticket_id, assignee_id)
    @ticket   = Ticket.find(ticket_id)
    @project  = @ticket.project
    @assignee = User.find(assignee_id)

    puts "------------------finally in assigned_notification mailer"
    puts Rails.application.credentials.dig(:gmail, :user_name)
    puts Rails.application.credentials.dig(:gmail, :app_password)
    puts :password
    puts @assignee.email
    mail(
      to: @assignee.email,
      subject: "[#{@project.name}] New ticket assigned: #{@ticket.name}"
    )
  end
end
