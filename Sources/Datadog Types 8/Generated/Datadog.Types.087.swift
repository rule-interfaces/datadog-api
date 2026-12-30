public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateTenancyConfigDataAttributesRegionsConfig: Hashable, Sendable, JSON.Coded {
        public var available: [String]?
        public var disabled: [String]?
        public var enabled: [String]?

        public init(available: [String]? = nil, disabled: [String]? = nil, enabled: [String]? = nil) {
            self.available = available
            self.disabled = disabled
            self.enabled = enabled
        }
    }
}
