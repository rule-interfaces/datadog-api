public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPIntegration: Hashable, Sendable, JSON.Coded {
        public var baseUrl: String
        public var credentials: Datadog.HTTPTokenAuth
        public let type: Datadog.HTTPIntegration.TypeValue

        public init(baseUrl: String, credentials: Datadog.HTTPTokenAuth) {
            self.baseUrl = baseUrl
            self.credentials = credentials
            self.type = .http
        }

        private init(baseUrl: String, credentials: Datadog.HTTPTokenAuth, type: Datadog.HTTPIntegration.TypeValue) {
            self.baseUrl = baseUrl
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.HTTPIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http = "HTTP"
    }
}
