public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineWebsocketSource: Hashable, Sendable, JSON.Coded {
        public var authStrategy: Datadog.ObservabilityPipelineWebsocketSource.AuthStrategy
        public var decoding: Datadog.ObservabilityPipelineWebsocketSource.Decoding
        public var id: String
        public let type: Datadog.ObservabilityPipelineWebsocketSource.TypeValue
        public var customKey: String?
        public var passwordKey: String?
        public var tls: Datadog.ObservabilityPipelineWebsocketSourceTls?
        public var tokenKey: String?
        public var uriKey: String?
        public var usernameKey: String?

        public init(
            authStrategy: Datadog.ObservabilityPipelineWebsocketSource.AuthStrategy,
            decoding: Datadog.ObservabilityPipelineWebsocketSource.Decoding,
            id: String,
            customKey: String? = nil,
            passwordKey: String? = nil,
            tls: Datadog.ObservabilityPipelineWebsocketSourceTls? = nil,
            tokenKey: String? = nil,
            uriKey: String? = nil,
            usernameKey: String? = nil
        ) {
            self.authStrategy = authStrategy
            self.decoding = decoding
            self.id = id
            self.customKey = customKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.uriKey = uriKey
            self.usernameKey = usernameKey
            self.type = .websocket
        }

        private init(
            authStrategy: Datadog.ObservabilityPipelineWebsocketSource.AuthStrategy,
            decoding: Datadog.ObservabilityPipelineWebsocketSource.Decoding,
            id: String,
            type: Datadog.ObservabilityPipelineWebsocketSource.TypeValue,
            customKey: String?,
            passwordKey: String?,
            tls: Datadog.ObservabilityPipelineWebsocketSourceTls?,
            tokenKey: String?,
            uriKey: String?,
            usernameKey: String?
        ) {
            self.authStrategy = authStrategy
            self.decoding = decoding
            self.id = id
            self.type = type
            self.customKey = customKey
            self.passwordKey = passwordKey
            self.tls = tls
            self.tokenKey = tokenKey
            self.uriKey = uriKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineWebsocketSource.AuthStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "basic": .basic
            case "bearer": .bearer
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .basic: "basic"
        case .bearer: "bearer"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineWebsocketSource.Decoding {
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

extension Datadog.ObservabilityPipelineWebsocketSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineWebsocketSource {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case basic
        case bearer
        case custom
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineWebsocketSource {
    public enum Decoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bytes
        case gelf
        case json
        case syslog
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineWebsocketSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case websocket
    }
}
