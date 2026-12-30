public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretRuleData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SecretRuleData.TypeValue
        public var attributes: Datadog.SecretRuleDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SecretRuleDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .secretRule
        }

        private init(type: Datadog.SecretRuleData.TypeValue, attributes: Datadog.SecretRuleDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SecretRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecretRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case secretRule = "secret_rule"
    }
}
