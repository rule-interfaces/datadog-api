public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsUtilizationScalarProductBreakdownEntry: Hashable, Sendable, JSON.Coded {
        public var product: String
        public var utilization: Double

        public init(product: String, utilization: Double) {
            self.product = product
            self.utilization = utilization
        }
    }
}
