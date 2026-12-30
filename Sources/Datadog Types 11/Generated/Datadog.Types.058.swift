public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutAnalysisPlanV2Attributes: Hashable, Sendable, JSON.Coded {
        public var bayesianPrior: Datadog.ExperimentsAnalysisPlanWriteV2RequestDataAttributesBayesianPrior?
        public var confidenceIntervalMethod: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes.ConfidenceIntervalMethod?
        public var confidenceLevel: Double?
        public var isCupedEnabled: Bool?
        public var isMultipleTestingCorrectionEnabled: Bool?
        public var preferentialBonferroniPrimaryMetricWeight: Double?

        public init(
            bayesianPrior: Datadog.ExperimentsAnalysisPlanWriteV2RequestDataAttributesBayesianPrior? = nil,
            confidenceIntervalMethod: Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes.ConfidenceIntervalMethod? = nil,
            confidenceLevel: Double? = nil,
            isCupedEnabled: Bool? = nil,
            isMultipleTestingCorrectionEnabled: Bool? = nil,
            preferentialBonferroniPrimaryMetricWeight: Double? = nil
        ) {
            self.bayesianPrior = bayesianPrior
            self.confidenceIntervalMethod = confidenceIntervalMethod
            self.confidenceLevel = confidenceLevel
            self.isCupedEnabled = isCupedEnabled
            self.isMultipleTestingCorrectionEnabled = isMultipleTestingCorrectionEnabled
            self.preferentialBonferroniPrimaryMetricWeight = preferentialBonferroniPrimaryMetricWeight
        }
    }
}

extension Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes.ConfidenceIntervalMethod {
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

extension Datadog.ExperimentsHoldoutAnalysisPlanV2Attributes {
    public enum ConfidenceIntervalMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sequential
        case fixedSample
        case bayesian
        case sequentialFixedHybrid
        case other(String)
    }
}
