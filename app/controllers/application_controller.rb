class ApplicationController < ActionController::API
  rescue_from EmbeddingsService::ServiceUnavailableError, with: :service_unavailable
  rescue_from ActiveRecord::RecordNotFound, with: :not_found
  rescue_from ActionController::ParameterMissing, with: :bad_request

  private

  def service_unavailable(e)
    render json: { error: "Service unavailable", detail: e.message }, status: :service_unavailable
  end

  def not_found
    render json: { error: "Not found" }, status: :not_found
  end

  def bad_request(e)
    render json: { error: e.message }, status: :bad_request
  end
end
