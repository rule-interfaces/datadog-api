public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFiltersAttributes: Hashable, Sendable, JSON.Coded {
        public var accountFilters: Datadog.AccountFilteringConfig?
        public var accountId: String?
        public var cloud: String?

        public init(accountFilters: Datadog.AccountFilteringConfig? = nil, accountId: String? = nil, cloud: String? = nil) {
            self.accountFilters = accountFilters
            self.accountId = accountId
            self.cloud = cloud
        }
    }
}
