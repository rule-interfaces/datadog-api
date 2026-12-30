public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsSankeyResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var links: [Datadog.ProductAnalyticsSankeyLink]?
        public var nodes: [Datadog.ProductAnalyticsSankeyNode]?

        public init(links: [Datadog.ProductAnalyticsSankeyLink]? = nil, nodes: [Datadog.ProductAnalyticsSankeyNode]? = nil) {
            self.links = links
            self.nodes = nodes
        }
    }
}
