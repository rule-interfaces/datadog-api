public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleDataCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MuteRuleAttributesCreate
        public let type: Datadog.MuteRuleDataCreate.TypeValue

        public init(attributes: Datadog.MuteRuleAttributesCreate) {
            self.attributes = attributes
            self.type = .muteRules
        }

        private init(attributes: Datadog.MuteRuleAttributesCreate, type: Datadog.MuteRuleDataCreate.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MuteRuleDataCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MuteRuleDataCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case muteRules = "mute_rules"
    }
}
