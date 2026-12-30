import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRuleRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CreateRuleRequestData.TypeValue.rule)
        public let type: Datadog.CreateRuleRequestData.TypeValue
        public var attributes: Datadog.RuleAttributesRequest?

        public init(attributes: Datadog.RuleAttributesRequest? = nil) {
            self.attributes = attributes
            self.type = .rule
        }

        private init(type: Datadog.CreateRuleRequestData.TypeValue, attributes: Datadog.RuleAttributesRequest?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.CreateRuleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateRuleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
