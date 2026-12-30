public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetAttributesCosts: Hashable, Sendable, JSON.Coded {
        public var actual: Double?
        public var amount: Double?
        public var forecast: Double?
        public var ootbForecast: Double?

        public init(actual: Double? = nil, amount: Double? = nil, forecast: Double? = nil, ootbForecast: Double? = nil) {
            self.actual = actual
            self.amount = amount
            self.forecast = forecast
            self.ootbForecast = ootbForecast
        }
    }
}
