public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesDependenciesItemsLocationsItems: Hashable, Sendable, JSON.Coded {
        public var block: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsFilePosition?
        public var name: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition?
        public var namespace: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition?
        public var version: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition?

        public init(
            block: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsFilePosition? = nil,
            name: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition? = nil,
            namespace: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition? = nil,
            version: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition? = nil
        ) {
            self.block = block
            self.name = name
            self.namespace = namespace
            self.version = version
        }
    }
}
