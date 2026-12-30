public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloStatusDataAttributes: Hashable, Sendable, JSON.Coded {
        public var errorBudgetRemaining: Double
        public var rawErrorBudgetRemaining: Datadog.RawErrorBudgetRemaining
        public var sli: Double
        public var spanPrecision: Int64
        public var state: String

        public init(errorBudgetRemaining: Double, rawErrorBudgetRemaining: Datadog.RawErrorBudgetRemaining, sli: Double, spanPrecision: Int64, state: String) {
            self.errorBudgetRemaining = errorBudgetRemaining
            self.rawErrorBudgetRemaining = rawErrorBudgetRemaining
            self.sli = sli
            self.spanPrecision = spanPrecision
            self.state = state
        }
    }
}
