public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPTokenAuth: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.HTTPTokenAuth.TypeValue
        public var body: Datadog.HTTPBody?
        public var headers: [Datadog.HTTPHeader]?
        public var httpTokens: [Datadog.HTTPTokenResponse]?
        public var tokens: [Datadog.HTTPToken]?
        public var urlParameters: [Datadog.UrlParam]?

        public init(
            body: Datadog.HTTPBody? = nil,
            headers: [Datadog.HTTPHeader]? = nil,
            httpTokens: [Datadog.HTTPTokenResponse]? = nil,
            tokens: [Datadog.HTTPToken]? = nil,
            urlParameters: [Datadog.UrlParam]? = nil
        ) {
            self.body = body
            self.headers = headers
            self.httpTokens = httpTokens
            self.tokens = tokens
            self.urlParameters = urlParameters
            self.type = .httpTokenAuth
        }

        private init(
            type: Datadog.HTTPTokenAuth.TypeValue,
            body: Datadog.HTTPBody?,
            headers: [Datadog.HTTPHeader]?,
            httpTokens: [Datadog.HTTPTokenResponse]?,
            tokens: [Datadog.HTTPToken]?,
            urlParameters: [Datadog.UrlParam]?
        ) {
            self.type = type
            self.body = body
            self.headers = headers
            self.httpTokens = httpTokens
            self.tokens = tokens
            self.urlParameters = urlParameters
        }
    }
}

extension Datadog.HTTPTokenAuth.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPTokenAuth {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpTokenAuth = "HTTPTokenAuth"
    }
}
