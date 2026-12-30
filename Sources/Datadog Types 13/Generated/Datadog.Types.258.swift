public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineHttpClientSource: Hashable, Sendable, JSON.Coded {
        public var decoding: Datadog.ObservabilityPipelineHttpClientSource.Decoding
        public var id: String
        public let type: Datadog.ObservabilityPipelineHttpClientSource.TypeValue
        public var authStrategy: Datadog.ObservabilityPipelineHttpClientSource.AuthStrategy?
        public var customKey: String?
        public var endpointUrlKey: String?
        public var passwordKey: String?
        public var scrapeIntervalSecs: Int64?
        public var scrapeTimeoutSecs: Int64?
        public var tls: Datadog.ObservabilityPipelineClientTls?
        public var tokenKey: String?
        public var usernameKey: String?

        public init(
            decoding: Datadog.ObservabilityPipelineHttpClientSource.Decoding,
            id: String,
            authStrategy: Datadog.ObservabilityPipelineHttpClientSource.AuthStrategy? = nil,
            customKey: String? = nil,
            endpointUrlKey: String? = nil,
            passwordKey: String? = nil,
            scrapeIntervalSecs: Int64? = nil,
            scrapeTimeoutSecs: Int64? = nil,
            tls: Datadog.ObservabilityPipelineClientTls? = nil,
            tokenKey: String? = nil,
            usernameKey: String? = nil
        ) {
            self.decoding = decoding
            self.id = id
            self.authStrategy = authStrategy
            self.customKey = customKey
            self.endpointUrlKey = endpointUrlKey
            self.passwordKey = passwordKey
            self.scrapeIntervalSecs = scrapeIntervalSecs
            self.scrapeTimeoutSecs = scrapeTimeoutSecs
            self.tls = tls
            self.tokenKey = tokenKey
            self.usernameKey = usernameKey
            self.type = .httpClient
        }

        private init(
            decoding: Datadog.ObservabilityPipelineHttpClientSource.Decoding,
            id: String,
            type: Datadog.ObservabilityPipelineHttpClientSource.TypeValue,
            authStrategy: Datadog.ObservabilityPipelineHttpClientSource.AuthStrategy?,
            customKey: String?,
            endpointUrlKey: String?,
            passwordKey: String?,
            scrapeIntervalSecs: Int64?,
            scrapeTimeoutSecs: Int64?,
            tls: Datadog.ObservabilityPipelineClientTls?,
            tokenKey: String?,
            usernameKey: String?
        ) {
            self.decoding = decoding
            self.id = id
            self.type = type
            self.authStrategy = authStrategy
            self.customKey = customKey
            self.endpointUrlKey = endpointUrlKey
            self.passwordKey = passwordKey
            self.scrapeIntervalSecs = scrapeIntervalSecs
            self.scrapeTimeoutSecs = scrapeTimeoutSecs
            self.tls = tls
            self.tokenKey = tokenKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineHttpClientSource.AuthStrategy {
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

extension Datadog.ObservabilityPipelineHttpClientSource.Decoding {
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

extension Datadog.ObservabilityPipelineHttpClientSource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineHttpClientSource {
    public enum AuthStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case basic
        case bearer
        case custom
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineHttpClientSource {
    public enum Decoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bytes
        case gelf
        case json
        case syslog
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineHttpClientSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpClient = "http_client"
    }
}
