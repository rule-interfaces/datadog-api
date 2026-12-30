public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityAgentInvestigationListItem]
        public var meta: Datadog.SecurityAgentInvestigationsListMeta

        public init(data: [Datadog.SecurityAgentInvestigationListItem], meta: Datadog.SecurityAgentInvestigationsListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
