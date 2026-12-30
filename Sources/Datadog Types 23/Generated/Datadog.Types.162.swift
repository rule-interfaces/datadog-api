public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRulesetRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.CreateRulesetRequestData.TypeValue
        public var attributes: Datadog.CreateRulesetRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.CreateRulesetRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .createRuleset
        }

        private init(type: Datadog.CreateRulesetRequestData.TypeValue, attributes: Datadog.CreateRulesetRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CreateRulesetRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateRulesetRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createRuleset = "create_ruleset"
    }
}
