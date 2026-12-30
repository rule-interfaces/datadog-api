public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillListMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SecurityAgentSkillListPage

        public init(page: Datadog.SecurityAgentSkillListPage) {
            self.page = page
        }
    }
}
