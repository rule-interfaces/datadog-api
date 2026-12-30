public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems: Hashable, Sendable, JSON.Coded {
        public var confidenceInterval: Datadog.ExperimentsConfidenceInterval?
        public var confidenceLevel: Double?
        public var evsi: Double?
        public var evsiFutureSe: Double?
        public var evsiUnavailableReason: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.EvsiUnavailableReason?
        public var expectationAboveZero: Double?
        public var expectationBelowZero: Double?
        public var globalLift: Double?
        public var globalLiftLowerBound: Double?
        public var globalLiftUpperBound: Double?
        public var isCupedAdjusted: Bool?
        public var isUnreliable: Bool?
        public var liftType: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.LiftType?
        public var method: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.Method?
        public var minimumExpectedRegret: Double?
        public var pValue: Double?
        public var pointEstimate: Double?
        public var probabilityAboveZero: Double?
        public var probabilityBelowZero: Double?
        public var standardError: Double?
        public var unreliableReason: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.UnreliableReason?
        public var variantMetricValue: Double?
        public var zScore: Double?

        public init(
            confidenceInterval: Datadog.ExperimentsConfidenceInterval? = nil,
            confidenceLevel: Double? = nil,
            evsi: Double? = nil,
            evsiFutureSe: Double? = nil,
            evsiUnavailableReason: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.EvsiUnavailableReason? = nil,
            expectationAboveZero: Double? = nil,
            expectationBelowZero: Double? = nil,
            globalLift: Double? = nil,
            globalLiftLowerBound: Double? = nil,
            globalLiftUpperBound: Double? = nil,
            isCupedAdjusted: Bool? = nil,
            isUnreliable: Bool? = nil,
            liftType: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.LiftType? = nil,
            method: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.Method? = nil,
            minimumExpectedRegret: Double? = nil,
            pValue: Double? = nil,
            pointEstimate: Double? = nil,
            probabilityAboveZero: Double? = nil,
            probabilityBelowZero: Double? = nil,
            standardError: Double? = nil,
            unreliableReason: Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.UnreliableReason? = nil,
            variantMetricValue: Double? = nil,
            zScore: Double? = nil
        ) {
            self.confidenceInterval = confidenceInterval
            self.confidenceLevel = confidenceLevel
            self.evsi = evsi
            self.evsiFutureSe = evsiFutureSe
            self.evsiUnavailableReason = evsiUnavailableReason
            self.expectationAboveZero = expectationAboveZero
            self.expectationBelowZero = expectationBelowZero
            self.globalLift = globalLift
            self.globalLiftLowerBound = globalLiftLowerBound
            self.globalLiftUpperBound = globalLiftUpperBound
            self.isCupedAdjusted = isCupedAdjusted
            self.isUnreliable = isUnreliable
            self.liftType = liftType
            self.method = method
            self.minimumExpectedRegret = minimumExpectedRegret
            self.pValue = pValue
            self.pointEstimate = pointEstimate
            self.probabilityAboveZero = probabilityAboveZero
            self.probabilityBelowZero = probabilityBelowZero
            self.standardError = standardError
            self.unreliableReason = unreliableReason
            self.variantMetricValue = variantMetricValue
            self.zScore = zScore
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.EvsiUnavailableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "traffic_unavailable": .trafficUnavailable
            case "insufficient_complete_days": .insufficientCompleteDays
            case "no_total_exposures": .noTotalExposures
            case "no_lookback_exposures": .noLookbackExposures
            case "invalid_traffic": .invalidTraffic
            case "invalid_standard_error": .invalidStandardError
            case "computation_failed": .computationFailed
            case "analysis_unavailable": .analysisUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .trafficUnavailable: "traffic_unavailable"
        case .insufficientCompleteDays: "insufficient_complete_days"
        case .noTotalExposures: "no_total_exposures"
        case .noLookbackExposures: "no_lookback_exposures"
        case .invalidTraffic: "invalid_traffic"
        case .invalidStandardError: "invalid_standard_error"
        case .computationFailed: "computation_failed"
        case .analysisUnavailable: "analysis_unavailable"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.LiftType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RELATIVE": .relative
            case "ABSOLUTE": .absolute
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .relative: "RELATIVE"
        case .absolute: "ABSOLUTE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIXED_SAMPLE": .fixedSample
            case "BAYESIAN": .bayesian
            case "SEQUENTIAL": .sequential
            case "SEQUENTIAL_FIXED_HYBRID": .sequentialFixedHybrid
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixedSample: "FIXED_SAMPLE"
        case .bayesian: "BAYESIAN"
        case .sequential: "SEQUENTIAL"
        case .sequentialFixedHybrid: "SEQUENTIAL_FIXED_HYBRID"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems.UnreliableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CONTROL_DENOMINATOR_NEAR_ZERO": .controlDenominatorNearZero
            case "TREATMENT_DENOMINATOR_NEAR_ZERO": .treatmentDenominatorNearZero
            case "CONTROL_AND_TREATMENT_DENOMINATORS_NEAR_ZERO": .controlAndTreatmentDenominatorsNearZero
            case "CONTROL_MEAN_NEAR_ZERO": .controlMeanNearZero
            case "ZERO_VARIANCE": .zeroVariance
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .controlDenominatorNearZero: "CONTROL_DENOMINATOR_NEAR_ZERO"
        case .treatmentDenominatorNearZero: "TREATMENT_DENOMINATOR_NEAR_ZERO"
        case .controlAndTreatmentDenominatorsNearZero: "CONTROL_AND_TREATMENT_DENOMINATORS_NEAR_ZERO"
        case .controlMeanNearZero: "CONTROL_MEAN_NEAR_ZERO"
        case .zeroVariance: "ZERO_VARIANCE"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems {
    public enum EvsiUnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case trafficUnavailable
        case insufficientCompleteDays
        case noTotalExposures
        case noLookbackExposures
        case invalidTraffic
        case invalidStandardError
        case computationFailed
        case analysisUnavailable
        case other(String)
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems {
    public enum LiftType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case relative
        case absolute
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixedSample
        case bayesian
        case sequential
        case sequentialFixedHybrid
        case unknown
        case other(String)
    }
}

extension Datadog.ExperimentsVariantResultsV2DTODataAttributesMetricsItemsAnalysesItems {
    public enum UnreliableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case controlDenominatorNearZero
        case treatmentDenominatorNearZero
        case controlAndTreatmentDenominatorsNearZero
        case controlMeanNearZero
        case zeroVariance
        case unknown
        case other(String)
    }
}
