public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachModeResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentOutreachModeAttributes
        public var id: String
        public let type: Datadog.SecurityAgentOutreachModeResponseData.TypeValue

        public init(attributes: Datadog.SecurityAgentOutreachModeAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .outreachPolicy
        }

        private init(attributes: Datadog.SecurityAgentOutreachModeAttributes, id: String, type: Datadog.SecurityAgentOutreachModeResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentOutreachModeResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentOutreachModeResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outreachPolicy = "outreach_policy"
    }
}
