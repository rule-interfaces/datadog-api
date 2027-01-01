public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV2Dot1Email: Hashable, Sendable, JSON.Coded {
        public var contact: String
        public let type: Datadog.ServiceDefinitionV2Dot1Email.TypeValue
        public var name: String?

        public init(contact: String, name: String? = nil) {
            self.contact = contact
            self.name = name
            self.type = .email
        }

        private init(contact: String, type: Datadog.ServiceDefinitionV2Dot1Email.TypeValue, name: String?) {
            self.contact = contact
            self.type = type
            self.name = name
        }
    }
}

extension Datadog.ServiceDefinitionV2Dot1Email.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceDefinitionV2Dot1Email {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
