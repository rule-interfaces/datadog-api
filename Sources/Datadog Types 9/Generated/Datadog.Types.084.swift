public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigPatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountFilters: Datadog.AccountFilteringConfig?
        public var isEnabled: Bool?

        public init(accountFilters: Datadog.AccountFilteringConfig? = nil, isEnabled: Bool? = nil) {
            self.accountFilters = accountFilters
            self.isEnabled = isEnabled
        }
    }
}
