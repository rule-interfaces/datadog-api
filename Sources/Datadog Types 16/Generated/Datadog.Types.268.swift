public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerGroupRelationships: Hashable, Sendable, JSON.Coded {
        public var containers: Datadog.ContainerGroupRelationshipsLink?

        public init(containers: Datadog.ContainerGroupRelationshipsLink? = nil) {
            self.containers = containers
        }
    }
}
