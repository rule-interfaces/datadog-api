public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetWithEntriesDataAttributesEntriesItemsCosts: Hashable, Sendable, JSON.Coded {
        public var actual: Double?
        public var amount: Double?
        public var customForecast: Double?
        public var forecast: Double?
        public var ootbForecast: Double?

        public init(actual: Double? = nil, amount: Double? = nil, customForecast: Double? = nil, forecast: Double? = nil, ootbForecast: Double? = nil) {
            self.actual = actual
            self.amount = amount
            self.customForecast = customForecast
            self.forecast = forecast
            self.ootbForecast = ootbForecast
        }
    }
}
