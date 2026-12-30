public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUsersRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AnonymizeUsersRequestAttributes
        public let type: Datadog.AnonymizeUsersRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AnonymizeUsersRequestAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .anonymizeUsersRequest
        }

        private init(attributes: Datadog.AnonymizeUsersRequestAttributes, type: Datadog.AnonymizeUsersRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AnonymizeUsersRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnonymizeUsersRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anonymizeUsersRequest = "anonymize_users_request"
    }
}
