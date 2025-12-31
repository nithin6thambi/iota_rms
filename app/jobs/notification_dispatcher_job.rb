class NotificationDispatcherJob < ApplicationJob
  queue_as :notifications

  retry_on StandardError, attempts: 3

  def perform(notification_id, channel)
    notification = Notification.find(notification_id)

    channel_record = notification.notification_channels.create!(
      channel_type: channel,
      status: :pending
    )

    result =
      case channel
      when "system" then NotificationSenders::SystemSender.call(notification)
      when "push"   then NotificationSenders::PushSender.call(notification)
      else { success: false, error: "Unknown channel #{channel}" }
      end

    if result[:success]
      channel_record.update!(status: :delivered, response_data: result)
    else
      channel_record.update!(status: :failed, response_data: result)
    end
  end
end

