public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var connections: [Datadog.ListConnectionsResponseDataAttributesConnectionsItems]?

        public init(connections: [Datadog.ListConnectionsResponseDataAttributesConnectionsItems]? = nil) {
            self.connections = connections
        }
    }
}
