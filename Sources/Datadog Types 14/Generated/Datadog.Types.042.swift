public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachModeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentOutreachModeAttributes
        public let type: Datadog.SecurityAgentOutreachModeUpdateData.TypeValue

        public init(attributes: Datadog.SecurityAgentOutreachModeAttributes) {
            self.attributes = attributes
            self.type = .outreachPolicy
        }

        private init(attributes: Datadog.SecurityAgentOutreachModeAttributes, type: Datadog.SecurityAgentOutreachModeUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentOutreachModeUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentOutreachModeUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outreachPolicy = "outreach_policy"
    }
}
