public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesDependenciesItemsLocationsItemsPosition: Hashable, Sendable, JSON.Coded {
        public var col: Int32?
        public var line: Int32?

        public init(col: Int32? = nil, line: Int32? = nil) {
            self.col = col
            self.line = line
        }
    }
}
