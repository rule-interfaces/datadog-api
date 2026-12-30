public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGooglePubSubSource: Hashable, Sendable, JSON.Coded {
        public var decoding: Datadog.ObservabilityPipelineGooglePubSubSource.Decoding
        public var id: String
        public var project: String
        public var subscription: String
        public let type: Datadog.ObservabilityPipelineGooglePubSubSource.TypeValue
        public var auth: Datadog.ObservabilityPipelineGcpAuth?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            decoding: Datadog.ObservabilityPipelineGooglePubSubSource.Decoding,
            id: String,
            project: String,
            subscription: String,
            auth: Datadog.ObservabilityPipelineGcpAuth? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.decoding = decoding
            self.id = id
            self.project = project
            self.subscription = subscription
            self.auth = auth
            self.tls = tls
            self.type = .googlePubsub
        }

        private init(
            decoding: Datadog.ObservabilityPipelineGooglePubSubSource.Decoding,
            id: String,
            project: String,
            subscription: String,
            type: Datadog.ObservabilityPipelineGooglePubSubSource.TypeValue,
            auth: Datadog.ObservabilityPipelineGcpAuth?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.decoding = decoding
            self.id = id
            self.project = project
            self.subscription = subscription
            self.type = type
            self.auth = auth
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineGooglePubSubSource.Decoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bytes": .bytes
            case "gelf": .gelf
            case "json": .json
            case "syslog": .syslog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bytes: "bytes"
        case .gelf: "gelf"
        case .json: "json"
        case .syslog: "syslog"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineGooglePubSubSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGooglePubSubSource {
    public enum Decoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bytes
        case gelf
        case json
        case syslog
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineGooglePubSubSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googlePubsub = "google_pubsub"
    }
}
