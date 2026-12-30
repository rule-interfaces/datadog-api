public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOpentelemetrySource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.ObservabilityPipelineOpentelemetrySource.TypeValue
        public var grpcAddressKey: String?
        public var http: Datadog.ObservabilityPipelineOpentelemetrySourceHttp?
        public var httpAddressKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?

        public init(
            id: String,
            grpcAddressKey: String? = nil,
            http: Datadog.ObservabilityPipelineOpentelemetrySourceHttp? = nil,
            httpAddressKey: String? = nil,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity? = nil
        ) {
            self.id = id
            self.grpcAddressKey = grpcAddressKey
            self.http = http
            self.httpAddressKey = httpAddressKey
            self.tls = tls
            self.type = .opentelemetry
        }

        private init(
            id: String,
            type: Datadog.ObservabilityPipelineOpentelemetrySource.TypeValue,
            grpcAddressKey: String?,
            http: Datadog.ObservabilityPipelineOpentelemetrySourceHttp?,
            httpAddressKey: String?,
            tls: Datadog.ObservabilityPipelineMtlsServerTlsWithClientIdentity?
        ) {
            self.id = id
            self.type = type
            self.grpcAddressKey = grpcAddressKey
            self.http = http
            self.httpAddressKey = httpAddressKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineOpentelemetrySource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineOpentelemetrySource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case opentelemetry
    }
}
