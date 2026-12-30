public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageGroupRelationships: Hashable, Sendable, JSON.Coded {
        public var containerImages: Datadog.ContainerImageGroupImagesRelationshipsLink?

        public init(containerImages: Datadog.ContainerImageGroupImagesRelationshipsLink? = nil) {
            self.containerImages = containerImages
        }
    }
}
