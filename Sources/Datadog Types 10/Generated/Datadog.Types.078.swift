import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributeConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CustomAttributeConfig.TypeValue.customAttribute)
        public let type: Datadog.CustomAttributeConfig.TypeValue
        public var attributes: Datadog.CustomAttributeConfigResourceAttributes?
        public var id: String?

        public init(attributes: Datadog.CustomAttributeConfigResourceAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customAttribute
        }

        private init(type: Datadog.CustomAttributeConfig.TypeValue, attributes: Datadog.CustomAttributeConfigResourceAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CustomAttributeConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomAttributeConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customAttribute = "custom_attribute"
    }
}
