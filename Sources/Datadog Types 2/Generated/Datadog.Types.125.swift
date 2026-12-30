public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeMetaPage: Hashable, Sendable, JSON.Coded {
        public var totalFilteredCount: Int64?

        public init(totalFilteredCount: Int64? = nil) {
            self.totalFilteredCount = totalFilteredCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeRunAsItem: Hashable, Sendable, JSON.Coded {
        public var principals: [String]

        public init(principals: [String]) {
            self.principals = principals
        }
    }
}
