require "test_helper"

class Api::MonthlyComparisonsControllerTest < ActionDispatch::IntegrationTest
  setup do
  end

  test "returns shaped monthly comparison for valid params" do
    get api_analytics_monthly_comparison_url,
        params: { store_id: "demo-auckland", months: 24 }

    assert_response :success
    body = JSON.parse(response.body)

    assert_equal "frontend-analytics-v2", body["contract"]
    assert_equal "demo-auckland", body["store"]["id"]
    assert body["summary"].key?("delta_sales_pct")
    assert_equal 24, body["months"].length
  end

  test "rejects missing store_id" do
    get api_analytics_monthly_comparison_url, params: { months: 24 }

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)

    assert_equal "invalid_params", body["error"]
    assert body["details"].key?("store_id")
  end

  test "rejects invalid months window" do
    get api_analytics_monthly_comparison_url,
        params: { store_id: "demo-auckland", months: 12 }

    assert_response :unprocessable_entity
    body = JSON.parse(response.body)

    assert_equal "invalid_params", body["error"]
    assert body["details"].key?("months")
  end
end
