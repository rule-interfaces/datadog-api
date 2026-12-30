public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2ListDTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var name: String
        public var status: Datadog.ExperimentsBanditV2ListDTODataAttributes.Status
        public var tags: [String]
        public var teams: [String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var optimalVariantKey: String?
        public var optimalVariantUnavailableReason: Datadog.ExperimentsBanditV2ListDTODataAttributes.OptimalVariantUnavailableReason?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            name: String,
            status: Datadog.ExperimentsBanditV2ListDTODataAttributes.Status,
            tags: [String],
            teams: [String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            optimalVariantKey: String? = nil,
            optimalVariantUnavailableReason: Datadog.ExperimentsBanditV2ListDTODataAttributes.OptimalVariantUnavailableReason? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.name = name
            self.status = status
            self.tags = tags
            self.teams = teams
            self.updatedAt = updatedAt
            self.endedAt = endedAt
            self.metricId = metricId
            self.optimalVariantKey = optimalVariantKey
            self.optimalVariantUnavailableReason = optimalVariantUnavailableReason
            self.startedAt = startedAt
            self.subjectTypeId = subjectTypeId
        }
    }
}

extension Datadog.ExperimentsBanditV2ListDTODataAttributes.OptimalVariantUnavailableReason {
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

extension Datadog.ExperimentsBanditV2ListDTODataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "SCHEDULED": .scheduled
            case "RUNNING": .running
            case "PAUSED": .paused
            case "STOPPED": .stopped
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .scheduled: "SCHEDULED"
        case .running: "RUNNING"
        case .paused: "PAUSED"
        case .stopped: "STOPPED"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsBanditV2ListDTODataAttributes {
    public enum OptimalVariantUnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noResultsYet
        case warmup
        case notEnoughData
        case noDifference
        case statsUnavailable
        case other(String)
    }
}

extension Datadog.ExperimentsBanditV2ListDTODataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case scheduled
        case running
        case paused
        case stopped
        case completed
        case other(String)
    }
}
