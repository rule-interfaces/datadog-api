public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditBayesianPriorInputV2: Hashable, Sendable, JSON.Coded {
        public var armStandardDeviation: Double?
        public var grandMean: Double?
        public var grandMeanStandardDeviation: Double?

        public init(armStandardDeviation: Double? = nil, grandMean: Double? = nil, grandMeanStandardDeviation: Double? = nil) {
            self.armStandardDeviation = armStandardDeviation
            self.grandMean = grandMean
            self.grandMeanStandardDeviation = grandMeanStandardDeviation
        }
    }
}
