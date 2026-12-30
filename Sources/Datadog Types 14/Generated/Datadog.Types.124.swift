public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var archiveComment: String?
        public var archiveReason: Datadog.SecurityMonitoringSignalUpdateAttributes.ArchiveReason?
        public var assignee: Datadog.SecurityMonitoringTriageUser?
        public var state: Datadog.SecurityMonitoringSignalUpdateAttributes.State?
        public var version: Int64?

        public init(
            archiveComment: String? = nil,
            archiveReason: Datadog.SecurityMonitoringSignalUpdateAttributes.ArchiveReason? = nil,
            assignee: Datadog.SecurityMonitoringTriageUser? = nil,
            state: Datadog.SecurityMonitoringSignalUpdateAttributes.State? = nil,
            version: Int64? = nil
        ) {
            self.archiveComment = archiveComment
            self.archiveReason = archiveReason
            self.assignee = assignee
            self.state = state
            self.version = version
        }
    }
}

extension Datadog.SecurityMonitoringSignalUpdateAttributes.ArchiveReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "false_positive": .falsePositive
            case "testing_or_maintenance": .testingOrMaintenance
            case "remediated": .remediated
            case "investigated_case_opened": .investigatedCaseOpened
            case "true_positive_benign": .truePositiveBenign
            case "true_positive_malicious": .truePositiveMalicious
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .falsePositive: "false_positive"
        case .testingOrMaintenance: "testing_or_maintenance"
        case .remediated: "remediated"
        case .investigatedCaseOpened: "investigated_case_opened"
        case .truePositiveBenign: "true_positive_benign"
        case .truePositiveMalicious: "true_positive_malicious"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringSignalUpdateAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "archived": .archived
            case "under_review": .underReview
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .archived: "archived"
        case .underReview: "under_review"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityMonitoringSignalUpdateAttributes {
    public enum ArchiveReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case falsePositive
        case testingOrMaintenance
        case remediated
        case investigatedCaseOpened
        case truePositiveBenign
        case truePositiveMalicious
        case other
        case otherValue(String)
    }
}

extension Datadog.SecurityMonitoringSignalUpdateAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case archived
        case underReview
        case other(String)
    }
}
