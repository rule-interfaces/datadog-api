public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageGroupImagesRelationshipsLink: Hashable, Sendable, JSON.Coded {
        public var data: [String]?
        public var links: Datadog.ContainerImageGroupRelationshipsLinks?

        public init(data: [String]? = nil, links: Datadog.ContainerImageGroupRelationshipsLinks? = nil) {
            self.data = data
            self.links = links
        }
    }
}
