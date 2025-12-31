class Current < ActiveSupport::CurrentAttributes
  attribute :user

  def reset
    self.user = nil
  end
end
