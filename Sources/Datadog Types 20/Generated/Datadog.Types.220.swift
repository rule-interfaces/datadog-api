public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomRuleAttributes
        public var id: String
        public let type: Datadog.CustomRuleResponseData.TypeValue

        public init(attributes: Datadog.CustomRuleAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customRule
        }

        private init(attributes: Datadog.CustomRuleAttributes, id: String, type: Datadog.CustomRuleResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CustomRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customRule = "custom_rule"
    }
}
