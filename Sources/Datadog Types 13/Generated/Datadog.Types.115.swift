public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandConcurrencyCap: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OnDemandConcurrencyCapAttributes?
        public var type: String?

        public init(attributes: Datadog.OnDemandConcurrencyCapAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
