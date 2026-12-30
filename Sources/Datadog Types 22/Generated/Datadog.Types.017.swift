public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UCConfigPair: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UCConfigPairData?

        public init(data: Datadog.UCConfigPairData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetWithEntries: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BudgetWithEntriesData?
        public var meta: Datadog.BudgetWithEntriesMeta?

        public init(data: Datadog.BudgetWithEntriesData? = nil, meta: Datadog.BudgetWithEntriesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
