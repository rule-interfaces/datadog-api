public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var accountTags: [String]?
        public var clusterFilters: [String]?

        public init(accountTags: [String]? = nil, clusterFilters: [String]? = nil) {
            self.accountTags = accountTags
            self.clusterFilters = clusterFilters
        }
    }
}
