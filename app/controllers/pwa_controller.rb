class PwaController < ApplicationController
  skip_before_action :verify_authenticity_token
  layout false

  def manifest; end
  def service_worker; end
end
