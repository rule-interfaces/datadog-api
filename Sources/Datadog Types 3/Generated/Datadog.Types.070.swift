public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanWriteV2RequestDataAttributesBayesianPrior: Hashable, Sendable, JSON.Coded {
        public var standardDeviation: Double
        public var degreesOfFreedom: Double?

        public init(standardDeviation: Double, degreesOfFreedom: Double? = nil) {
            self.standardDeviation = standardDeviation
            self.degreesOfFreedom = degreesOfFreedom
        }
    }
}
