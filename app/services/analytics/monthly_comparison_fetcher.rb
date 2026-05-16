module Analytics
  class MonthlyComparisonFetcher
    def initialize(client: ChallengeApi::Client.new)
      @client = client
    end

    def call(params)
      @client.monthly_comparison(params.to_query)
    end
  end
end
