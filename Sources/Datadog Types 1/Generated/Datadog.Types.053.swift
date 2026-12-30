public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseArrayMeta: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?

        public init(totalCount: Int64? = nil) {
            self.totalCount = totalCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPatchRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var isEnabled: Bool

        public init(isEnabled: Bool) {
            self.isEnabled = isEnabled
        }
    }
}
