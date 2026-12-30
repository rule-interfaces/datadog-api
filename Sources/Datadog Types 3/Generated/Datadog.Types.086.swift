public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems: Hashable, Sendable, JSON.Coded {
        public var experimentId: String?
        public var outcome: Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems.Outcome?

        public init(experimentId: String? = nil, outcome: Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems.Outcome? = nil) {
            self.experimentId = experimentId
            self.outcome = outcome
        }
    }
}

extension Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRIGGERED": .triggered
            case "SKIPPED_ALREADY_RUNNING": .skippedAlreadyRunning
            case "SKIPPED_NOT_EDITABLE": .skippedNotEditable
            case "SKIPPED_ORG_AT_CAPACITY": .skippedOrgAtCapacity
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .triggered: "TRIGGERED"
        case .skippedAlreadyRunning: "SKIPPED_ALREADY_RUNNING"
        case .skippedNotEditable: "SKIPPED_NOT_EDITABLE"
        case .skippedOrgAtCapacity: "SKIPPED_ORG_AT_CAPACITY"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsRefreshExperimentResultsBatchMetaV2DTOResultsItems {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case triggered
        case skippedAlreadyRunning
        case skippedNotEditable
        case skippedOrgAtCapacity
        case failed
        case other(String)
    }
}
