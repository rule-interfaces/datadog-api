public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplunkHecSourceValidToken: Hashable, Sendable, JSON.Coded {
        public var tokenKey: String
        public var enabled: Bool?
        public var fieldToAdd: Datadog.ObservabilityPipelineSourceValidTokenFieldToAdd?

        public init(tokenKey: String, enabled: Bool? = nil, fieldToAdd: Datadog.ObservabilityPipelineSourceValidTokenFieldToAdd? = nil) {
            self.tokenKey = tokenKey
            self.enabled = enabled
            self.fieldToAdd = fieldToAdd
        }
    }
}
