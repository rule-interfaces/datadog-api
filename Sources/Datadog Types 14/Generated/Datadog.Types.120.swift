public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSkillAttributes
        public var id: String
        public let type: Datadog.SecurityAgentSkillData.TypeValue

        public init(attributes: Datadog.SecurityAgentSkillAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .skills
        }

        private init(attributes: Datadog.SecurityAgentSkillAttributes, id: String, type: Datadog.SecurityAgentSkillData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSkillData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSkillData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skills
    }
}
