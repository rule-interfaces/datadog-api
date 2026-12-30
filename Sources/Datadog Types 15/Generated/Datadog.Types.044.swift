import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRuleRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateRuleRequestData.TypeValue.rule)
        public let type: Datadog.UpdateRuleRequestData.TypeValue
        public var attributes: Datadog.RuleAttributesRequest?

        public init(attributes: Datadog.RuleAttributesRequest? = nil) {
            self.attributes = attributes
            self.type = .rule
        }

        private init(type: Datadog.UpdateRuleRequestData.TypeValue, attributes: Datadog.RuleAttributesRequest?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateRuleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateRuleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rule
    }
}
