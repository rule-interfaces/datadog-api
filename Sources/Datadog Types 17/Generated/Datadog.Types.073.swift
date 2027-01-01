public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCampaignsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CampaignResponseData]
        public var meta: Datadog.PaginatedResponseMeta

        public init(data: [Datadog.CampaignResponseData], meta: Datadog.PaginatedResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
