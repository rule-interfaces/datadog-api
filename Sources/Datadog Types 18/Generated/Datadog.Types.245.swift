public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineXsiamDestination: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineXsiamDestination.Encoding
        public var id: String
        public var inputs: [String]
        public var sourceIdentifierField: String
        public let type: Datadog.ObservabilityPipelineXsiamDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineXsiamDestinationCompression?
        public var defaultSourceIdentifier: String?
        public var endpointUrlKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?
        public var tokenKey: String?

        public init(
            encoding: Datadog.ObservabilityPipelineXsiamDestination.Encoding,
            id: String,
            inputs: [String],
            sourceIdentifierField: String,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineXsiamDestinationCompression? = nil,
            defaultSourceIdentifier: String? = nil,
            endpointUrlKey: String? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil,
            tokenKey: String? = nil
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.sourceIdentifierField = sourceIdentifierField
            self.buffer = buffer
            self.compression = compression
            self.defaultSourceIdentifier = defaultSourceIdentifier
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.type = .xsiam
        }

        private init(
            encoding: Datadog.ObservabilityPipelineXsiamDestination.Encoding,
            id: String,
            inputs: [String],
            sourceIdentifierField: String,
            type: Datadog.ObservabilityPipelineXsiamDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineXsiamDestinationCompression?,
            defaultSourceIdentifier: String?,
            endpointUrlKey: String?,
            tls: Datadog.ObservabilityPipelineTls?,
            tokenKey: String?
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.sourceIdentifierField = sourceIdentifierField
            self.type = type
            self.buffer = buffer
            self.compression = compression
            self.defaultSourceIdentifier = defaultSourceIdentifier
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.tokenKey = tokenKey
        }
    }
}

extension Datadog.ObservabilityPipelineXsiamDestination.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "raw_message": .rawMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .rawMessage: "raw_message"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineXsiamDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineXsiamDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineXsiamDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case xsiam
    }
}
