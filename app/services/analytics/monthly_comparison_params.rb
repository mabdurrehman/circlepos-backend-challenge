module Analytics
  class MonthlyComparisonParams
    class InvalidParams < StandardError
      attr_reader :errors

      def initialize(errors)
        @errors = errors
        super("Invalid parameters")
      end
    end

    ALLOWED_MONTHS = [ 24, 36 ].freeze
    ALLOWED_CATEGORIES = %w[fiction non-fiction children gift].freeze
    ALLOWED_CHANNELS = %w[in_store web phone].freeze

    attr_reader :store_id, :months, :category_id, :channel

    def self.build!(params)
      new(params).tap(&:validate!)
    end

    def initialize(params)
      @store_id = params[:store_id].to_s.strip.presence
      @months = (params[:months].presence || 24).to_i
      @category_id = params[:category_id].to_s.strip.presence
      @channel = params[:channel].to_s.strip.presence
    end

    def validate!
      errors = {}
      errors[:store_id] = "is required" if store_id.blank?
      errors[:months] = "must be 24 or 36" unless ALLOWED_MONTHS.include?(months)
      errors[:category_id] = "is not allowed" if category_id.present? && !ALLOWED_CATEGORIES.include?(category_id)
      errors[:channel] = "is not allowed" if channel.present? && !ALLOWED_CHANNELS.include?(channel)

      raise InvalidParams, errors if errors.any?
    end

    def to_query
      {
        store_id: store_id,
        months: months,
        category_id: category_id,
        channel: channel
      }.compact
    end
  end
end
