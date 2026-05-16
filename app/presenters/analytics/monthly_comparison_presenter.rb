module Analytics
  class MonthlyComparisonPresenter
    def initialize(payload)
      @payload = payload
    end

    def as_json
      {
        contract: @payload["contract"],
        store: {
          id: @payload["store_id"],
          name: @payload["store_name"],
          region: @payload["region"],
          currency: @payload["currency"],
          timezone: @payload["timezone"]
        },
        filters: @payload["filters_applied"],
        summary: @payload["summary"],
        months: @payload["months"]
      }
    end
  end
end
