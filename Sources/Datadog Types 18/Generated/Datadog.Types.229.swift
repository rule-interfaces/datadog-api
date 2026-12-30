public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineCrowdStrikeNextGenSiemDestination: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.Encoding
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression?
        public var endpointUrlKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?
        public var tokenKey: String?

        public init(
            encoding: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.Encoding,
            id: String,
            inputs: [String],
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression? = nil,
            endpointUrlKey: String? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil,
            tokenKey: String? = nil
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.compression = compression
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.type = .crowdstrikeNextGenSiem
        }

        private init(
            encoding: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.Encoding,
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestinationCompression?,
            endpointUrlKey: String?,
            tls: Datadog.ObservabilityPipelineTls?,
            tokenKey: String?
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.compression = compression
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.tokenKey = tokenKey
        }
    }
}

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.Encoding {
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

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineCrowdStrikeNextGenSiemDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case crowdstrikeNextGenSiem = "crowdstrike_next_gen_siem"
    }
}
