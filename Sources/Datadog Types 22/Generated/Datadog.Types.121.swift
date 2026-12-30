public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleBasedViewData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RuleBasedViewAttributes
        public var id: String
        public let type: Datadog.RuleBasedViewData.TypeValue

        public init(attributes: Datadog.RuleBasedViewAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .ruleBasedView
        }

        private init(attributes: Datadog.RuleBasedViewAttributes, id: String, type: Datadog.RuleBasedViewData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RuleBasedViewData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RuleBasedViewData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ruleBasedView = "rule_based_view"
    }
}
