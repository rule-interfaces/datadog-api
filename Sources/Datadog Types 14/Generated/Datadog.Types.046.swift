public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentSkillUpdateAttributes
        public var id: String
        public let type: Datadog.SecurityAgentSkillUpdateData.TypeValue

        public init(attributes: Datadog.SecurityAgentSkillUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .skills
        }

        private init(attributes: Datadog.SecurityAgentSkillUpdateAttributes, id: String, type: Datadog.SecurityAgentSkillUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentSkillUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentSkillUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case skills
    }
}
