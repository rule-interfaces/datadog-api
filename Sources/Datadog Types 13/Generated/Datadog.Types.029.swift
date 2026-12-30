public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMApplicationCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMApplicationCreateAttributes
        public let type: Datadog.RUMApplicationCreate.TypeValue

        public init(attributes: Datadog.RUMApplicationCreateAttributes) {
            self.attributes = attributes
            self.type = .rumApplicationCreate
        }

        private init(attributes: Datadog.RUMApplicationCreateAttributes, type: Datadog.RUMApplicationCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMApplicationCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMApplicationCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rumApplicationCreate = "rum_application_create"
    }
}
