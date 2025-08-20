class TicketAssigneeNotificationJob < ApplicationJob
  queue_as :mailers

  def perform(ticket_id)
    puts "Inside the job, starting,,"
    ticket = Ticket.find_by(id: ticket_id)
    return unless ticket

    # unique, present emails only
    puts "Inside the job, sending now"
    assignee_ids = ticket.assignees.distinct.pluck(:id)
    assignee_ids.each do |uid|
        puts ticket.id, uid
        TicketMailer.assigned_notification(ticket.id, uid).deliver_now
        # We are already inside a background job → deliver_now is fine.
        # (If you used deliver_later here, you'd enqueue mailers within a job again.)
    end
  end
end
