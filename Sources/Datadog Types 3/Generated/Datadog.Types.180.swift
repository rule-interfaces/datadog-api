public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanV2MutationResponseDataAttributesBayesianPrior: Hashable, Sendable, JSON.Coded {
        public var degreesOfFreedom: Double?
        public var standardDeviation: Double?

        public init(degreesOfFreedom: Double? = nil, standardDeviation: Double? = nil) {
            self.degreesOfFreedom = degreesOfFreedom
            self.standardDeviation = standardDeviation
        }
    }
}
