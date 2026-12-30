public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentVersionsV2Page: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?

        public init(totalCount: Int64? = nil) {
            self.totalCount = totalCount
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAgentsV2Page: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?
        public var totalFilteredCount: Int64?

        public init(totalCount: Int64? = nil, totalFilteredCount: Int64? = nil) {
            self.totalCount = totalCount
            self.totalFilteredCount = totalFilteredCount
        }
    }
}
