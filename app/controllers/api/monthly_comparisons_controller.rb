module Api
  class MonthlyComparisonsController < BaseController
    def show
      params_object = Analytics::MonthlyComparisonParams.build!(monthly_comparison_params)
      payload = Analytics::MonthlyComparisonFetcher.new.call(params_object)
      presenter = Analytics::MonthlyComparisonPresenter.new(payload)

      render json: presenter.as_json
    end

    private

    def monthly_comparison_params
      params.permit(:store_id, :months, :category_id, :channel)
    end
  end
end
