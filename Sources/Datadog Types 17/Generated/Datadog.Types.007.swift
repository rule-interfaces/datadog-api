public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListInvestigationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ListInvestigationsResponseData]
        public var links: Datadog.ListInvestigationsResponseLinks
        public var meta: Datadog.ListInvestigationsResponseMeta

        public init(data: [Datadog.ListInvestigationsResponseData], links: Datadog.ListInvestigationsResponseLinks, meta: Datadog.ListInvestigationsResponseMeta) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
