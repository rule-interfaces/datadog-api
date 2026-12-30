import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnonymizeUsersResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AnonymizeUsersResponseData.TypeValue.anonymizeUsersResponse)
        public let type: Datadog.AnonymizeUsersResponseData.TypeValue
        public var attributes: Datadog.AnonymizeUsersResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.AnonymizeUsersResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .anonymizeUsersResponse
        }

        private init(type: Datadog.AnonymizeUsersResponseData.TypeValue, attributes: Datadog.AnonymizeUsersResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AnonymizeUsersResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AnonymizeUsersResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anonymizeUsersResponse = "anonymize_users_response"
    }
}
