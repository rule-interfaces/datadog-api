public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineNodesData: Hashable, Sendable, JSON.Coded {
        public var columns: [Datadog.TopologyMapInlineNodeColumn]

        public init(columns: [Datadog.TopologyMapInlineNodeColumn]) {
            self.columns = columns
        }
    }
}
