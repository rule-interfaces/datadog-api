public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsanaAccessTokenUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.AsanaAccessTokenUpdate.TypeValue
        public var accessToken: Datadog.AsanaAccessTokenUpdateAccessToken?

        public init(accessToken: Datadog.AsanaAccessTokenUpdateAccessToken? = nil) {
            self.accessToken = accessToken
            self.type = .asanaAccessToken
        }

        private init(type: Datadog.AsanaAccessTokenUpdate.TypeValue, accessToken: Datadog.AsanaAccessTokenUpdateAccessToken?) {
            self.type = type
            self.accessToken = accessToken
        }
    }
}

extension Datadog.AsanaAccessTokenUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AsanaAccessTokenUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case asanaAccessToken = "AsanaAccessToken"
    }
}
