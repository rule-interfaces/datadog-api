public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersonalAccessTokenUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PersonalAccessTokenUpdateAttributes
        public var id: String
        public let type: Datadog.PersonalAccessTokenUpdateData.TypeValue

        public init(attributes: Datadog.PersonalAccessTokenUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .personalAccessTokens
        }

        private init(attributes: Datadog.PersonalAccessTokenUpdateAttributes, id: String, type: Datadog.PersonalAccessTokenUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PersonalAccessTokenUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PersonalAccessTokenUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case personalAccessTokens = "personal_access_tokens"
    }
}
