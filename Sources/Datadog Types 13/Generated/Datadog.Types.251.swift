public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatadogAgentSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineDatadogAgentSource.TypeValue
        public var addressKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(id: String, addressKey: String? = nil, tls: Datadog.ObservabilityPipelineTls? = nil) {
            self.id = id
            self.addressKey = addressKey
            self.tls = tls
            self.type = .datadogAgent
        }

        private init(id: String, type: Datadog.ObservabilityPipelineDatadogAgentSource.TypeValue, addressKey: String?, tls: Datadog.ObservabilityPipelineTls?) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineDatadogAgentSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatadogAgentSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogAgent = "datadog_agent"
    }
}
