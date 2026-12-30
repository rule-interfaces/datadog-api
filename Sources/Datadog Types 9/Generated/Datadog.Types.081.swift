public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFiltersPatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountFilters: Datadog.AccountFilteringConfig

        public init(accountFilters: Datadog.AccountFilteringConfig) {
            self.accountFilters = accountFilters
        }
    }
}
