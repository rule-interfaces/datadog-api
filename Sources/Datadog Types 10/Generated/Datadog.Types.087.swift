public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerImageMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.ContainerImageMetaPage?

        public init(pagination: Datadog.ContainerImageMetaPage? = nil) {
            self.pagination = pagination
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.ContainerMetaPage?

        public init(pagination: Datadog.ContainerMetaPage? = nil) {
            self.pagination = pagination
        }
    }
}
