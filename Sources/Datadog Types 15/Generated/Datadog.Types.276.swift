public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineEdgesData: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.TopologyMapInlineEdgeColumn]

        public init(columns: [Datadog.TopologyMapInlineEdgeColumn]) {
            self.columns = columns
        }
    }
}
