public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPIntegrationUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.HTTPIntegrationUpdate.TypeValue
        public var baseUrl: String?
        public var credentials: Datadog.HTTPTokenAuthUpdate?

        public init(baseUrl: String? = nil, credentials: Datadog.HTTPTokenAuthUpdate? = nil) {
            self.baseUrl = baseUrl
            self.credentials = credentials
            self.type = .http
        }

        private init(type: Datadog.HTTPIntegrationUpdate.TypeValue, baseUrl: String?, credentials: Datadog.HTTPTokenAuthUpdate?) {
            self.type = type
            self.baseUrl = baseUrl
            self.credentials = credentials
        }
    }
}

extension Datadog.HTTPIntegrationUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPIntegrationUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http = "HTTP"
    }
}
