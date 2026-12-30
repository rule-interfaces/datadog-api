public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapInlineData: Hashable, Sendable, JSON.Coded {
        public var edges: Datadog.TopologyMapInlineEdgesData?
        public var nodes: Datadog.TopologyMapInlineNodesData?

        public init(edges: Datadog.TopologyMapInlineEdgesData? = nil, nodes: Datadog.TopologyMapInlineNodesData? = nil) {
            self.edges = edges
            self.nodes = nodes
        }
    }
}
