public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityAgentSituationalKnowledgeData]
        public var meta: Datadog.SecurityAgentSituationalKnowledgeListMeta

        public init(data: [Datadog.SecurityAgentSituationalKnowledgeData], meta: Datadog.SecurityAgentSituationalKnowledgeListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
