public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditVariantResultV2: Hashable, Sendable, JSON.Coded {
        public var featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var matureObservations: Int64
        public var confidenceInterval: Datadog.ExperimentsBanditNullableConfidenceIntervalV2?
        public var dataStatus: Datadog.ExperimentsBanditVariantResultV2.DataStatus?
        public var pointEstimate: Double?
        public var posteriorUnavailableReason: Datadog.ExperimentsBanditVariantResultV2.PosteriorUnavailableReason?
        public var probabilityOfBeingOptimal: Double?
        public var variantKey: String?

        public init(
            featureFlagVariantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            matureObservations: Int64,
            confidenceInterval: Datadog.ExperimentsBanditNullableConfidenceIntervalV2? = nil,
            dataStatus: Datadog.ExperimentsBanditVariantResultV2.DataStatus? = nil,
            pointEstimate: Double? = nil,
            posteriorUnavailableReason: Datadog.ExperimentsBanditVariantResultV2.PosteriorUnavailableReason? = nil,
            probabilityOfBeingOptimal: Double? = nil,
            variantKey: String? = nil
        ) {
            self.featureFlagVariantId = featureFlagVariantId
            self.matureObservations = matureObservations
            self.confidenceInterval = confidenceInterval
            self.dataStatus = dataStatus
            self.pointEstimate = pointEstimate
            self.posteriorUnavailableReason = posteriorUnavailableReason
            self.probabilityOfBeingOptimal = probabilityOfBeingOptimal
            self.variantKey = variantKey
        }
    }
}

extension Datadog.ExperimentsBanditVariantResultV2.DataStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usable": .usable
            case "insufficient_data": .insufficientData
            case "zero_variance": .zeroVariance
            case "pooled_within_variance": .pooledWithinVariance
            case "pooled_total_variance": .pooledTotalVariance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "usable"
        case .insufficientData: "insufficient_data"
        case .zeroVariance: "zero_variance"
        case .pooledWithinVariance: "pooled_within_variance"
        case .pooledTotalVariance: "pooled_total_variance"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditVariantResultV2.PosteriorUnavailableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "no_data": .noData
            case "insufficient_data": .insufficientData
            case "zero_variance": .zeroVariance
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noData: "no_data"
        case .insufficientData: "insufficient_data"
        case .zeroVariance: "zero_variance"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditVariantResultV2 {
    public enum DataStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case insufficientData
        case zeroVariance
        case pooledWithinVariance
        case pooledTotalVariance
        case other(String)
    }
}

extension Datadog.ExperimentsBanditVariantResultV2 {
    public enum PosteriorUnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noData
        case insufficientData
        case zeroVariance
        case other(String)
    }
}
