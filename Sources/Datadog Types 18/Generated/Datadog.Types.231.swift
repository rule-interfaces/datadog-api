public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGoogleChronicleDestination: Hashable, Sendable, JSON.Coded {
        public var customerId: String
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineGoogleChronicleDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineGcpAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var encoding: Datadog.ObservabilityPipelineGoogleChronicleDestination.Encoding?
        public var endpointUrlKey: String?
        public var logType: String?

        public init(
            customerId: String,
            id: String,
            inputs: [String],
            auth: Datadog.ObservabilityPipelineGcpAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            encoding: Datadog.ObservabilityPipelineGoogleChronicleDestination.Encoding? = nil,
            endpointUrlKey: String? = nil,
            logType: String? = nil
        ) {
            self.customerId = customerId
            self.id = id
            self.inputs = inputs
            self.auth = auth
            self.buffer = buffer
            self.encoding = encoding
            self.endpointUrlKey = endpointUrlKey
            self.logType = logType
            self.type = .googleChronicle
        }

        private init(
            customerId: String,
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineGoogleChronicleDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineGcpAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            encoding: Datadog.ObservabilityPipelineGoogleChronicleDestination.Encoding?,
            endpointUrlKey: String?,
            logType: String?
        ) {
            self.customerId = customerId
            self.id = id
            self.inputs = inputs
            self.type = type
            self.auth = auth
            self.buffer = buffer
            self.encoding = encoding
            self.endpointUrlKey = endpointUrlKey
            self.logType = logType
        }
    }
}

extension Datadog.ObservabilityPipelineGoogleChronicleDestination.Encoding {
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

extension Datadog.ObservabilityPipelineGoogleChronicleDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGoogleChronicleDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineGoogleChronicleDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleChronicle = "google_chronicle"
    }
}
