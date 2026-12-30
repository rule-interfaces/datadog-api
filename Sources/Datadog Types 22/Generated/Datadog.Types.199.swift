public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SastRulesetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SastRulesetDataAttributes
        public var id: String
        public let type: Datadog.SastRulesetData.TypeValue

        public init(attributes: Datadog.SastRulesetDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rulesets
        }

        private init(attributes: Datadog.SastRulesetDataAttributes, id: String, type: Datadog.SastRulesetData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SastRulesetData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SastRulesetData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rulesets
    }
}
