public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyRequestCustomProjectionDimension: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var dimension: String

        public init(column: String, dimension: String) {
            self.column = column
            self.dimension = dimension
        }
    }
}
