public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSkillCreateAttributes
        public let type: Datadog.SecurityAgentSkillCreateData.TypeValue

        public init(attributes: Datadog.SecurityAgentSkillCreateAttributes) {
            self.attributes = attributes
            self.type = .skills
        }

        private init(attributes: Datadog.SecurityAgentSkillCreateAttributes, type: Datadog.SecurityAgentSkillCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSkillCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSkillCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skills
    }
}
