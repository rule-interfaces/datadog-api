public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesDependenciesItemsLocationsItemsNullableFilePosition: Hashable, Sendable, JSON.Coded {
        public var end: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsPosition?
        public var fileName: String?
        public var role: String?
        public var start: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsPosition?

        public init(
            end: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsPosition? = nil,
            fileName: String? = nil,
            role: String? = nil,
            start: Datadog.ScaRequestDataAttributesDependenciesItemsLocationsItemsPosition? = nil
        ) {
            self.end = end
            self.fileName = fileName
            self.role = role
            self.start = start
        }
    }
}
