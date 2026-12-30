public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListFindingsMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ListFindingsPage?
        public var snapshotTimestamp: Int64?

        public init(page: Datadog.ListFindingsPage? = nil, snapshotTimestamp: Int64? = nil) {
            self.page = page
            self.snapshotTimestamp = snapshotTimestamp
        }
    }
}
