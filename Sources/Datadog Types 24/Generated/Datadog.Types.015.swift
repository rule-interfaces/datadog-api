public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImagesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ContainerImageItem]?
        public var links: Datadog.ContainerImagesResponseLinks?
        public var meta: Datadog.ContainerImageMeta?

        public init(data: [Datadog.ContainerImageItem]? = nil, links: Datadog.ContainerImagesResponseLinks? = nil, meta: Datadog.ContainerImageMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
