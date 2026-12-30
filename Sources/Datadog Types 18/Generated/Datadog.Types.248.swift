public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSplunkHecMetricsDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineSplunkHecMetricsDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineSplunkHecMetricsDestination.Compression?
        public var defaultNamespace: String?
        public var endpointUrlKey: String?
        public var index: String?
        public var source: String?
        public var sourcetype: String?
        public var tls: Datadog.ObservabilityPipelineTls?
        public var tokenKey: String?

        public init(
            id: String,
            inputs: [String],
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineSplunkHecMetricsDestination.Compression? = nil,
            defaultNamespace: String? = nil,
            endpointUrlKey: String? = nil,
            index: String? = nil,
            source: String? = nil,
            sourcetype: String? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil,
            tokenKey: String? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.compression = compression
            self.defaultNamespace = defaultNamespace
            self.endpointUrlKey = endpointUrlKey
            self.index = index
            self.source = source
            self.sourcetype = sourcetype
            self.tls = tls
            self.tokenKey = tokenKey
            self.type = .splunkHecMetrics
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineSplunkHecMetricsDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineSplunkHecMetricsDestination.Compression?,
            defaultNamespace: String?,
            endpointUrlKey: String?,
            index: String?,
            source: String?,
            sourcetype: String?,
            tls: Datadog.ObservabilityPipelineTls?,
            tokenKey: String?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.compression = compression
            self.defaultNamespace = defaultNamespace
            self.endpointUrlKey = endpointUrlKey
            self.index = index
            self.source = source
            self.sourcetype = sourcetype
            self.tls = tls
            self.tokenKey = tokenKey
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecMetricsDestination.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSplunkHecMetricsDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSplunkHecMetricsDestination {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSplunkHecMetricsDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case splunkHecMetrics = "splunk_hec_metrics"
    }
}
