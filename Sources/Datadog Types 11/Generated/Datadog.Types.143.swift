public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsAnalysisPlanV2MutationResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var bayesianPrior: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributesBayesianPrior?
        public var confidenceIntervalMethod: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes.ConfidenceIntervalMethod?
        public var confidenceLevel: Double?
        public var cupedLookbackPeriodDays: Int64?
        public var experimentAutoEndDays: Int64?
        public var experimentMinDuration: Int64?
        public var experimentMinSampleSize: Int64?
        public var hasCustomAnalysisSettings: Bool?
        public var isCupedEnabled: Bool?
        public var isMultipleTestingCorrectionEnabled: Bool?
        public var preferentialBonferroniPrimaryMetricWeight: Double?
        public var targetDurationDays: Int64?

        public init(
            bayesianPrior: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributesBayesianPrior? = nil,
            confidenceIntervalMethod: Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes.ConfidenceIntervalMethod? = nil,
            confidenceLevel: Double? = nil,
            cupedLookbackPeriodDays: Int64? = nil,
            experimentAutoEndDays: Int64? = nil,
            experimentMinDuration: Int64? = nil,
            experimentMinSampleSize: Int64? = nil,
            hasCustomAnalysisSettings: Bool? = nil,
            isCupedEnabled: Bool? = nil,
            isMultipleTestingCorrectionEnabled: Bool? = nil,
            preferentialBonferroniPrimaryMetricWeight: Double? = nil,
            targetDurationDays: Int64? = nil
        ) {
            self.bayesianPrior = bayesianPrior
            self.confidenceIntervalMethod = confidenceIntervalMethod
            self.confidenceLevel = confidenceLevel
            self.cupedLookbackPeriodDays = cupedLookbackPeriodDays
            self.experimentAutoEndDays = experimentAutoEndDays
            self.experimentMinDuration = experimentMinDuration
            self.experimentMinSampleSize = experimentMinSampleSize
            self.hasCustomAnalysisSettings = hasCustomAnalysisSettings
            self.isCupedEnabled = isCupedEnabled
            self.isMultipleTestingCorrectionEnabled = isMultipleTestingCorrectionEnabled
            self.preferentialBonferroniPrimaryMetricWeight = preferentialBonferroniPrimaryMetricWeight
            self.targetDurationDays = targetDurationDays
        }
    }
}

extension Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes.ConfidenceIntervalMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Sequential": .sequential
            case "FixedSample": .fixedSample
            case "Bayesian": .bayesian
            case "SequentialFixedHybrid": .sequentialFixedHybrid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sequential: "Sequential"
        case .fixedSample: "FixedSample"
        case .bayesian: "Bayesian"
        case .sequentialFixedHybrid: "SequentialFixedHybrid"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsAnalysisPlanV2MutationResponseDataAttributes {
    public enum ConfidenceIntervalMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sequential
        case fixedSample
        case bayesian
        case sequentialFixedHybrid
        case other(String)
    }
}
