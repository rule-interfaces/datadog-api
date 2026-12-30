public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityAgentSkillData]
        public var meta: Datadog.SecurityAgentSkillListMeta

        public init(data: [Datadog.SecurityAgentSkillData], meta: Datadog.SecurityAgentSkillListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
