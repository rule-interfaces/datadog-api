public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeConfigUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CustomAttributeConfigUpdate.TypeValue
        public var attributes: Datadog.CustomAttributeConfigUpdateAttributes?

        public init(attributes: Datadog.CustomAttributeConfigUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .customAttribute
        }

        private init(type: Datadog.CustomAttributeConfigUpdate.TypeValue, attributes: Datadog.CustomAttributeConfigUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CustomAttributeConfigUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomAttributeConfigUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customAttribute = "custom_attribute"
    }
}
