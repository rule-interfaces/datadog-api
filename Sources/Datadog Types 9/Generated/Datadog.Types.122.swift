public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityServiceResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityServiceAttributes
        public var id: String
        public let type: Datadog.ApplicationSecurityServiceResource.TypeValue

        public init(attributes: Datadog.ApplicationSecurityServiceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .serviceEnv
        }

        private init(attributes: Datadog.ApplicationSecurityServiceAttributes, id: String, type: Datadog.ApplicationSecurityServiceResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityServiceResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityServiceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serviceEnv = "service_env"
    }
}
