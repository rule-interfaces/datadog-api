public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCurConfigResponseDataAttributesAccountFilters: Hashable, Sendable, JSON.Coded {
        public var excludedAccounts: [String]?
        public var includeNewAccounts: Bool?
        public var includedAccounts: [String]?

        public init(excludedAccounts: [String]? = nil, includeNewAccounts: Bool? = nil, includedAccounts: [String]? = nil) {
            self.excludedAccounts = excludedAccounts
            self.includeNewAccounts = includeNewAccounts
            self.includedAccounts = includedAccounts
        }
    }
}
