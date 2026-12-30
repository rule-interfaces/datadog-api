public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvestigationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GetInvestigationResponseData
        public var links: Datadog.GetInvestigationResponseLinks

        public init(data: Datadog.GetInvestigationResponseData, links: Datadog.GetInvestigationResponseLinks) {
            self.data = data
            self.links = links
        }
    }
}
