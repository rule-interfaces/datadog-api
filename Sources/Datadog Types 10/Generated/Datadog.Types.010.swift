public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeConfigCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomAttributeConfigAttributesCreate
        public let type: Datadog.CustomAttributeConfigCreate.TypeValue

        public init(attributes: Datadog.CustomAttributeConfigAttributesCreate) {
            self.attributes = attributes
            self.type = .customAttribute
        }

        private init(attributes: Datadog.CustomAttributeConfigAttributesCreate, type: Datadog.CustomAttributeConfigCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CustomAttributeConfigCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomAttributeConfigCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customAttribute = "custom_attribute"
    }
}
