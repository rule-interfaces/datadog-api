public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleDataUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MuteRuleAttributesCreate
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.MuteRuleDataUpdate.TypeValue

        public init(attributes: Datadog.MuteRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .muteRules
        }

        private init(attributes: Datadog.MuteRuleAttributesCreate, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.MuteRuleDataUpdate.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MuteRuleDataUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MuteRuleDataUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case muteRules = "mute_rules"
    }
}
