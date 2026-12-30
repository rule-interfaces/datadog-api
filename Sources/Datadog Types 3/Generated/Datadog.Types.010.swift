public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphSnapshot: Hashable, Sendable, JSON.Coded {
        public var graphDef: String?
        public var metricQuery: String?
        public var snapshotUrl: String?

        public init(graphDef: String? = nil, metricQuery: String? = nil, snapshotUrl: String? = nil) {
            self.graphDef = graphDef
            self.metricQuery = metricQuery
            self.snapshotUrl = snapshotUrl
        }
    }
}
