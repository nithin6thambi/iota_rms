class Api::V1::EspWeightsController < Api::V1::ApiController
  skip_before_action :verify_authenticity_token

  def create
    payload = params.permit(
      :device_id,
      :logic_id,
      :device_type,
      :sample_code,
      :upload_timestamp,
      :employee_id,
      :employee_code,
      :sample_id,
      data: [:weight_value]
    )

    weight_value = payload.dig(:data, :weight_value)

    return render_error("Weight missing") if weight_value.blank?

    # Convert string → float safely
    weight = weight_value.to_f
    return render_error("Invalid weight") if weight <= 0

    # 🔗 LINK THIS TO YOUR DOMAIN
    # Example: BatchItem or SampleWeight
    record = SampleWeight.create!(
      device_id: payload[:device_id],
      sample_id: payload[:sample_id],
      employee_id: payload[:employee_id],
      weight_g: weight,
      raw_payload: payload.to_h
    )

    render json: {
      status: "success",
      id: record.id,
      weight: weight
    }, status: :ok
  end

  private

  def render_error(msg)
    render json: { error: msg }, status: :unprocessable_entity
  end
end
