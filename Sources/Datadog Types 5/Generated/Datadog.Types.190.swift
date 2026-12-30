public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorFormulaAndFunctionAggregateQueryFilter: Hashable, Sendable, JSON.Coded {
        public var baseAttribute: String
        public var filterAttribute: String
        public var exclude: Bool?

        public init(baseAttribute: String, filterAttribute: String, exclude: Bool? = nil) {
            self.baseAttribute = baseAttribute
            self.filterAttribute = filterAttribute
            self.exclude = exclude
        }
    }
}
