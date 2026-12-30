public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSocketDestination: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineSocketDestination.Encoding
        public var framing: Datadog.ObservabilityPipelineSocketDestinationFraming
        public var id: String
        public var inputs: [String]
        public var mode: Datadog.ObservabilityPipelineSocketDestination.Mode
        public let type: Datadog.ObservabilityPipelineSocketDestination.TypeValue
        public var addressKey: String?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var tls: Datadog.ObservabilityPipelineClientTls?

        public init(
            encoding: Datadog.ObservabilityPipelineSocketDestination.Encoding,
            framing: Datadog.ObservabilityPipelineSocketDestinationFraming,
            id: String,
            inputs: [String],
            mode: Datadog.ObservabilityPipelineSocketDestination.Mode,
            addressKey: String? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            tls: Datadog.ObservabilityPipelineClientTls? = nil
        ) {
            self.encoding = encoding
            self.framing = framing
            self.id = id
            self.inputs = inputs
            self.mode = mode
            self.addressKey = addressKey
            self.buffer = buffer
            self.tls = tls
            self.type = .socket
        }

        private init(
            encoding: Datadog.ObservabilityPipelineSocketDestination.Encoding,
            framing: Datadog.ObservabilityPipelineSocketDestinationFraming,
            id: String,
            inputs: [String],
            mode: Datadog.ObservabilityPipelineSocketDestination.Mode,
            type: Datadog.ObservabilityPipelineSocketDestination.TypeValue,
            addressKey: String?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            tls: Datadog.ObservabilityPipelineClientTls?
        ) {
            self.encoding = encoding
            self.framing = framing
            self.id = id
            self.inputs = inputs
            self.mode = mode
            self.type = type
            self.addressKey = addressKey
            self.buffer = buffer
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineSocketDestination.Encoding {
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

extension Datadog.ObservabilityPipelineSocketDestination.Mode {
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

extension Datadog.ObservabilityPipelineSocketDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSocketDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSocketDestination {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSocketDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case socket
    }
}
