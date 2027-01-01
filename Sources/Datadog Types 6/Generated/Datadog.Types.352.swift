public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLORawErrorBudgetRemaining: Hashable, Sendable, JSON.Coded {
        public var unit: String?
        public var value: Double?

        public init(unit: String? = nil, value: Double? = nil) {
            self.unit = unit
            self.value = value
        }
    }
}
