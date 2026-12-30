public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineSyslogNgSource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var mode: Datadog.ObservabilityPipelineSyslogNgSource.Mode
        public let type: Datadog.ObservabilityPipelineSyslogNgSource.TypeValue
        public var addressKey: String?
        public var tls: Datadog.ObservabilityPipelineMtlsServerTls?

        public init(id: String, mode: Datadog.ObservabilityPipelineSyslogNgSource.Mode, addressKey: String? = nil, tls: Datadog.ObservabilityPipelineMtlsServerTls? = nil) {
            self.id = id
            self.mode = mode
            self.addressKey = addressKey
            self.tls = tls
            self.type = .syslogNg
        }

        private init(
            id: String,
            mode: Datadog.ObservabilityPipelineSyslogNgSource.Mode,
            type: Datadog.ObservabilityPipelineSyslogNgSource.TypeValue,
            addressKey: String?,
            tls: Datadog.ObservabilityPipelineMtlsServerTls?
        ) {
            self.id = id
            self.mode = mode
            self.type = type
            self.addressKey = addressKey
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineSyslogNgSource.Mode {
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

extension Datadog.ObservabilityPipelineSyslogNgSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineSyslogNgSource {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineSyslogNgSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case syslogNg = "syslog_ng"
    }
}
