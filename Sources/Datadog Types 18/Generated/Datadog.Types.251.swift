public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketSource: Hashable, Sendable, JSON.Coded {
        public var framing: Datadog.ObservabilityPipelineSocketSourceFraming
        public var id: String
        public var mode: Datadog.ObservabilityPipelineSocketSource.Mode
        public let type: Datadog.ObservabilityPipelineSocketSource.TypeValue
        public var addressKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTls?

        public init(
            framing: Datadog.ObservabilityPipelineSocketSourceFraming,
            id: String,
            mode: Datadog.ObservabilityPipelineSocketSource.Mode,
            addressKey: String? = nil,
            tls: Datadog.ObservabilityPipelineMtlsServerTls? = nil
        ) {
            self.framing = framing
            self.id = id
            self.mode = mode
            self.addressKey = addressKey
            self.tls = tls
            self.type = .socket
        }

        private init(
            framing: Datadog.ObservabilityPipelineSocketSourceFraming,
            id: String,
            mode: Datadog.ObservabilityPipelineSocketSource.Mode,
            type: Datadog.ObservabilityPipelineSocketSource.TypeValue,
            addressKey: String?,
            tls: Datadog.ObservabilityPipelineMtlsServerTls?
        ) {
            self.framing = framing
            self.id = id
            self.mode = mode
            self.type = type
            self.addressKey = addressKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSource.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineSocketSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketSource {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSocketSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socket
    }
}
