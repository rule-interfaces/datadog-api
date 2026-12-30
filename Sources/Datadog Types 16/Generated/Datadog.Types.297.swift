public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsanaAccessToken: Hashable, Sendable, JSON.Coded {
        public var accessToken: Datadog.AsanaAccessTokenAccessToken
        public let type: Datadog.AsanaAccessToken.TypeValue

        public init(accessToken: Datadog.AsanaAccessTokenAccessToken) {
            self.accessToken = accessToken
            self.type = .asanaAccessToken
        }

        private init(accessToken: Datadog.AsanaAccessTokenAccessToken, type: Datadog.AsanaAccessToken.TypeValue) {
            self.accessToken = accessToken
            self.type = type
        }
    }
}

extension Datadog.AsanaAccessToken.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AsanaAccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asanaAccessToken = "AsanaAccessToken"
    }
}
