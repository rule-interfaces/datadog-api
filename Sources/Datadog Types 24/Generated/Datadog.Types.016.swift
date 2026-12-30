public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ContainerItem]?
        public var links: Datadog.ContainersResponseLinks?
        public var meta: Datadog.ContainerMeta?

        public init(data: [Datadog.ContainerItem]? = nil, links: Datadog.ContainersResponseLinks? = nil, meta: Datadog.ContainerMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
