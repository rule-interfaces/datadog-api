public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetStatusRespData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RulesetStatusRespDataAttributes
        public var id: String
        public let type: Datadog.RulesetStatusRespData.TypeValue

        public init(attributes: Datadog.RulesetStatusRespDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rulesetStatus
        }

        private init(attributes: Datadog.RulesetStatusRespDataAttributes, id: String, type: Datadog.RulesetStatusRespData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RulesetStatusRespData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RulesetStatusRespData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesetStatus = "ruleset_status"
    }
}
