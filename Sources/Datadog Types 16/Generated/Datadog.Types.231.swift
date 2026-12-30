public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditResultsV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var confidenceLevel: Double
        public var pointEstimates: [Datadog.ExperimentsBanditPointEstimateV2]
        public var state: Datadog.ExperimentsBanditResultsV2DTODataAttributes.State
        public var variants: [Datadog.ExperimentsBanditVariantResultV2]
        public var configVersion: Int64?
        public var dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var desiredChange: Datadog.ExperimentsBanditResultsV2DTODataAttributes.DesiredChange?
        public var nextRefreshAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var optimalVariantKey: String?
        public var optimalVariantUnavailableReason: Datadog.ExperimentsBanditResultsV2DTODataAttributes.OptimalVariantUnavailableReason?
        public var refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statisticsStatus: Datadog.ExperimentsBanditResultsV2DTODataAttributes.StatisticsStatus?

        public init(
            confidenceLevel: Double,
            pointEstimates: [Datadog.ExperimentsBanditPointEstimateV2],
            state: Datadog.ExperimentsBanditResultsV2DTODataAttributes.State,
            variants: [Datadog.ExperimentsBanditVariantResultV2],
            configVersion: Int64? = nil,
            dataAsOf: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            desiredChange: Datadog.ExperimentsBanditResultsV2DTODataAttributes.DesiredChange? = nil,
            nextRefreshAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            optimalVariantKey: String? = nil,
            optimalVariantUnavailableReason: Datadog.ExperimentsBanditResultsV2DTODataAttributes.OptimalVariantUnavailableReason? = nil,
            refreshId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            resultsLastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statisticsStatus: Datadog.ExperimentsBanditResultsV2DTODataAttributes.StatisticsStatus? = nil
        ) {
            self.confidenceLevel = confidenceLevel
            self.pointEstimates = pointEstimates
            self.state = state
            self.variants = variants
            self.configVersion = configVersion
            self.dataAsOf = dataAsOf
            self.desiredChange = desiredChange
            self.nextRefreshAt = nextRefreshAt
            self.optimalVariantKey = optimalVariantKey
            self.optimalVariantUnavailableReason = optimalVariantUnavailableReason
            self.refreshId = refreshId
            self.resultsLastUpdated = resultsLastUpdated
            self.statisticsStatus = statisticsStatus
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes.DesiredChange {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_INCREASES": .metricIncreases
            case "METRIC_DECREASES": .metricDecreases
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricIncreases: "METRIC_INCREASES"
        case .metricDecreases: "METRIC_DECREASES"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes.OptimalVariantUnavailableReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_RESULTS_YET": .noResultsYet
            case "WARMUP": .warmup
            case "NOT_ENOUGH_DATA": .notEnoughData
            case "NO_DIFFERENCE": .noDifference
            case "STATS_UNAVAILABLE": .statsUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noResultsYet: "NO_RESULTS_YET"
        case .warmup: "WARMUP"
        case .notEnoughData: "NOT_ENOUGH_DATA"
        case .noDifference: "NO_DIFFERENCE"
        case .statsUnavailable: "STATS_UNAVAILABLE"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WAITING_FOR_FIRST_REFRESH": .waitingForFirstRefresh
            case "WARMUP": .warmup
            case "OPTIMIZING": .optimizing
            case "STATS_UNAVAILABLE": .statsUnavailable
            case "ENDED": .ended
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .waitingForFirstRefresh: "WAITING_FOR_FIRST_REFRESH"
        case .warmup: "WARMUP"
        case .optimizing: "OPTIMIZING"
        case .statsUnavailable: "STATS_UNAVAILABLE"
        case .ended: "ENDED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes.StatisticsStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "calculated": .calculated
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .calculated: "calculated"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes {
    public enum DesiredChange: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricIncreases
        case metricDecreases
        case other(String)
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes {
    public enum OptimalVariantUnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noResultsYet
        case warmup
        case notEnoughData
        case noDifference
        case statsUnavailable
        case other(String)
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case waitingForFirstRefresh
        case warmup
        case optimizing
        case statsUnavailable
        case ended
        case other(String)
    }
}

extension Datadog.ExperimentsBanditResultsV2DTODataAttributes {
    public enum StatisticsStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case calculated
        case failed
        case other(String)
    }
}
