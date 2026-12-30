public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRulesetRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UpdateRulesetRequestData.TypeValue
        public var attributes: Datadog.UpdateRulesetRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.UpdateRulesetRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .updateRuleset
        }

        private init(type: Datadog.UpdateRulesetRequestData.TypeValue, attributes: Datadog.UpdateRulesetRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UpdateRulesetRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateRulesetRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case updateRuleset = "update_ruleset"
    }
}
