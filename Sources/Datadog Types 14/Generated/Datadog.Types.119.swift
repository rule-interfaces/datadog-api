public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeListMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SecurityAgentSituationalKnowledgeListPage

        public init(page: Datadog.SecurityAgentSituationalKnowledgeListPage) {
            self.page = page
        }
    }
}
