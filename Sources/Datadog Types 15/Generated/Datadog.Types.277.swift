public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyRequestCustomProjection: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Datadog.TopologyRequestCustomProjectionDimension]
        public let type: Datadog.TopologyRequestCustomProjection.TypeValue

        public init(dimensions: [Datadog.TopologyRequestCustomProjectionDimension]) {
            self.dimensions = dimensions
            self.type = .customTopologyMapNode
        }

        private init(dimensions: [Datadog.TopologyRequestCustomProjectionDimension], type: Datadog.TopologyRequestCustomProjection.TypeValue) {
            self.dimensions = dimensions
            self.type = type
        }
    }
}

extension Datadog.TopologyRequestCustomProjection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TopologyRequestCustomProjection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customTopologyMapNode = "custom_topology_map_node"
    }
}
