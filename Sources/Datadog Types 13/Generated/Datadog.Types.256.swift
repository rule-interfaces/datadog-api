public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineFluentdSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineFluentdSource.TypeValue
        public var addressKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTls?

        public init(id: String, addressKey: String? = nil, tls: Datadog.ObservabilityPipelineMtlsServerTls? = nil) {
            self.id = id
            self.addressKey = addressKey
            self.tls = tls
            self.type = .fluentd
        }

        private init(id: String, type: Datadog.ObservabilityPipelineFluentdSource.TypeValue, addressKey: String?, tls: Datadog.ObservabilityPipelineMtlsServerTls?) {
            self.id = id
            self.type = type
            self.addressKey = addressKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineFluentdSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineFluentdSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fluentd
    }
}
