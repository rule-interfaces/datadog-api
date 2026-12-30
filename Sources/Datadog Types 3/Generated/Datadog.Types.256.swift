public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricPropertyFilter: Hashable, Sendable, JSON.Coded {
        public var measureId: String?
        public var operation: String?
        public var propertyId: String?
        public var values: [String]?

        public init(measureId: String? = nil, operation: String? = nil, propertyId: String? = nil, values: [String]? = nil) {
            self.measureId = measureId
            self.operation = operation
            self.propertyId = propertyId
            self.values = values
        }
    }
}
