public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PersonalAccessTokenCreateAttributes
        public let type: Datadog.PersonalAccessTokenCreateData.TypeValue

        public init(attributes: Datadog.PersonalAccessTokenCreateAttributes) {
            self.attributes = attributes
            self.type = .personalAccessTokens
        }

        private init(attributes: Datadog.PersonalAccessTokenCreateAttributes, type: Datadog.PersonalAccessTokenCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.PersonalAccessTokenCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PersonalAccessTokenCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalAccessTokens = "personal_access_tokens"
    }
}
