public import Coder
public import Datadog_Types_1
public import Datadog_Types_12
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MuteRuleAttributesResponse
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.MuteRuleDataResponse.TypeValue

        public init(attributes: Datadog.MuteRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .muteRules
        }

        private init(attributes: Datadog.MuteRuleAttributesResponse, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.MuteRuleDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MuteRuleDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MuteRuleDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case muteRules = "mute_rules"
    }
}
