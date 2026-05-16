module Api
  class BaseController < ActionController::API
    rescue_from Analytics::MonthlyComparisonParams::InvalidParams, with: :render_invalid_params
    rescue_from ChallengeApi::Client::Error, with: :render_upstream_error

    private

    def render_invalid_params(exception)
      render json: { error: "invalid_params", details: exception.errors }, status: :unprocessable_entity
    end

    def render_upstream_error(exception)
      render json: { error: "upstream_unavailable", message: exception.message }, status: :bad_gateway
    end
  end
end
