public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPTokenAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.HTTPTokenAuthUpdate.TypeValue
        public var body: Datadog.HTTPBody?
        public var headers: [Datadog.HTTPHeaderUpdate]?
        public var tokens: [Datadog.HTTPTokenUpdate]?
        public var urlParameters: [Datadog.UrlParamUpdate]?

        public init(body: Datadog.HTTPBody? = nil, headers: [Datadog.HTTPHeaderUpdate]? = nil, tokens: [Datadog.HTTPTokenUpdate]? = nil, urlParameters: [Datadog.UrlParamUpdate]? = nil) {
            self.body = body
            self.headers = headers
            self.tokens = tokens
            self.urlParameters = urlParameters
            self.type = .httpTokenAuth
        }

        private init(
            type: Datadog.HTTPTokenAuthUpdate.TypeValue,
            body: Datadog.HTTPBody?,
            headers: [Datadog.HTTPHeaderUpdate]?,
            tokens: [Datadog.HTTPTokenUpdate]?,
            urlParameters: [Datadog.UrlParamUpdate]?
        ) {
            self.type = type
            self.body = body
            self.headers = headers
            self.tokens = tokens
            self.urlParameters = urlParameters
        }
    }
}

extension Datadog.HTTPTokenAuthUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HTTPTokenAuthUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpTokenAuth = "HTTPTokenAuth"
    }
}
