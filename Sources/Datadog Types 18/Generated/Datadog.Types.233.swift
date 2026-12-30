public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGooglePubSubDestination: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineGooglePubSubDestination.Encoding
        public var id: String
        public var inputs: [String]
        public var project: String
        public var topic: String
        public let type: Datadog.ObservabilityPipelineGooglePubSubDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineGcpAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var endpointUrlKey: String?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            encoding: Datadog.ObservabilityPipelineGooglePubSubDestination.Encoding,
            id: String,
            inputs: [String],
            project: String,
            topic: String,
            auth: Datadog.ObservabilityPipelineGcpAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            endpointUrlKey: String? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.project = project
            self.topic = topic
            self.auth = auth
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
            self.type = .googlePubsub
        }

        private init(
            encoding: Datadog.ObservabilityPipelineGooglePubSubDestination.Encoding,
            id: String,
            inputs: [String],
            project: String,
            topic: String,
            type: Datadog.ObservabilityPipelineGooglePubSubDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineGcpAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            endpointUrlKey: String?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.project = project
            self.topic = topic
            self.type = type
            self.auth = auth
            self.buffer = buffer
            self.endpointUrlKey = endpointUrlKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineGooglePubSubDestination.Encoding {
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

extension Datadog.ObservabilityPipelineGooglePubSubDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGooglePubSubDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineGooglePubSubDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googlePubsub = "google_pubsub"
    }
}
