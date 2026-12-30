public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_20
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditV2DTODataAttributes: Hashable, Sendable, JSON.Coded {
        public var aggregationWindowSeconds: Int64
        public var bayesianPrior: Datadog.ExperimentsBanditBayesianPriorV2
        public var configVersion: Int64
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var lookbackSeconds: Int64
        public var name: String
        public var status: Datadog.ExperimentsBanditV2DTODataAttributes.Status
        public var tags: [String]
        public var teams: [String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var variants: [Datadog.ExperimentsBanditVariantV2]
        public var activePolicy: Datadog.ExperimentsBanditPolicyV2?
        public var datadogFlagConfiguration: Datadog.ExperimentsBanditFlagConfigurationV2?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var latestRefresh: Datadog.ExperimentsBanditRefreshV2?
        public var metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var optimalVariantKey: String?
        public var optimalVariantUnavailableReason: Datadog.ExperimentsBanditV2DTODataAttributes.OptimalVariantUnavailableReason?
        public var refreshScheduleId: String?
        public var scheduledEndAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scheduledEndFailure: Datadog.ExperimentsBanditScheduledEndFailureV2?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var warmupSeconds: Int64?

        @inline(never)
        public init(
            aggregationWindowSeconds: Int64,
            bayesianPrior: Datadog.ExperimentsBanditBayesianPriorV2,
            configVersion: Int64,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            lookbackSeconds: Int64,
            name: String,
            status: Datadog.ExperimentsBanditV2DTODataAttributes.Status,
            tags: [String],
            teams: [String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            variants: [Datadog.ExperimentsBanditVariantV2],
            activePolicy: Datadog.ExperimentsBanditPolicyV2? = nil,
            datadogFlagConfiguration: Datadog.ExperimentsBanditFlagConfigurationV2? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exposureSqlModelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            latestRefresh: Datadog.ExperimentsBanditRefreshV2? = nil,
            metricId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            optimalVariantKey: String? = nil,
            optimalVariantUnavailableReason: Datadog.ExperimentsBanditV2DTODataAttributes.OptimalVariantUnavailableReason? = nil,
            refreshScheduleId: String? = nil,
            scheduledEndAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledEndFailure: Datadog.ExperimentsBanditScheduledEndFailureV2? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subjectTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            warmupSeconds: Int64? = nil
        ) {
            self.aggregationWindowSeconds = aggregationWindowSeconds
            self.bayesianPrior = bayesianPrior
            self.configVersion = configVersion
            self.createdAt = createdAt
            self.description = description
            self.lookbackSeconds = lookbackSeconds
            self.name = name
            self.status = status
            self.tags = tags
            self.teams = teams
            self.updatedAt = updatedAt
            self.variants = variants
            self.activePolicy = activePolicy
            self.datadogFlagConfiguration = datadogFlagConfiguration
            self.endedAt = endedAt
            self.exposureSqlModelId = exposureSqlModelId
            self.latestRefresh = latestRefresh
            self.metricId = metricId
            self.optimalVariantKey = optimalVariantKey
            self.optimalVariantUnavailableReason = optimalVariantUnavailableReason
            self.refreshScheduleId = refreshScheduleId
            self.scheduledEndAt = scheduledEndAt
            self.scheduledEndFailure = scheduledEndFailure
            self.startedAt = startedAt
            self.subjectTypeId = subjectTypeId
            self.warmupSeconds = warmupSeconds
        }
    }
}

extension Datadog.ExperimentsBanditV2DTODataAttributes.OptimalVariantUnavailableReason {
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

extension Datadog.ExperimentsBanditV2DTODataAttributes.Status {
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

extension Datadog.ExperimentsBanditV2DTODataAttributes {
    public enum OptimalVariantUnavailableReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noResultsYet
        case warmup
        case notEnoughData
        case noDifference
        case statsUnavailable
        case other(String)
    }
}

extension Datadog.ExperimentsBanditV2DTODataAttributes {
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
