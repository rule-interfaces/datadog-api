public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawErrorBudgetRemaining: Hashable, Sendable, JSON.Coded {
        public var unit: String
        public var value: Double

        public init(unit: String, value: Double) {
            self.unit = unit
            self.value = value
        }
    }
}
