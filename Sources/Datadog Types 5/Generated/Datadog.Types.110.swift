public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandConcurrencyCapAttributes: Hashable, Sendable, JSON.Coded {
        public var onDemandConcurrencyCap: Double?

        public init(onDemandConcurrencyCap: Double? = nil) {
            self.onDemandConcurrencyCap = onDemandConcurrencyCap
        }
    }
}
