import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalTriageAttributes: Hashable, Sendable, JSON.Coded {
        public var assignee: Datadog.SecurityMonitoringTriageUser
        public var incidentIds: [Int64]
        public var state: Datadog.SecurityMonitoringSignalTriageAttributes.State
        public var archiveComment: String?
        public var archiveCommentTimestamp: Int64?
        public var archiveCommentUser: Datadog.SecurityMonitoringTriageUser?
        public var archiveReason: Datadog.SecurityMonitoringSignalTriageAttributes.ArchiveReason?
        public var cases: [Datadog.SecurityMonitoringSignalCase]?
        @Named("hasCase")
        public var hasCase: Bool?
        public var stateUpdateTimestamp: Int64?
        public var stateUpdateUser: Datadog.SecurityMonitoringTriageUser?

        public init(
            assignee: Datadog.SecurityMonitoringTriageUser,
            incidentIds: [Int64],
            state: Datadog.SecurityMonitoringSignalTriageAttributes.State,
            archiveComment: String? = nil,
            archiveCommentTimestamp: Int64? = nil,
            archiveCommentUser: Datadog.SecurityMonitoringTriageUser? = nil,
            archiveReason: Datadog.SecurityMonitoringSignalTriageAttributes.ArchiveReason? = nil,
            cases: [Datadog.SecurityMonitoringSignalCase]? = nil,
            hasCase: Bool? = nil,
            stateUpdateTimestamp: Int64? = nil,
            stateUpdateUser: Datadog.SecurityMonitoringTriageUser? = nil
        ) {
            self.assignee = assignee
            self.incidentIds = incidentIds
            self.state = state
            self.archiveComment = archiveComment
            self.archiveCommentTimestamp = archiveCommentTimestamp
            self.archiveCommentUser = archiveCommentUser
            self.archiveReason = archiveReason
            self.cases = cases
            self.hasCase = hasCase
            self.stateUpdateTimestamp = stateUpdateTimestamp
            self.stateUpdateUser = stateUpdateUser
        }
    }
}

extension Datadog.SecurityMonitoringSignalTriageAttributes.ArchiveReason {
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

extension Datadog.SecurityMonitoringSignalTriageAttributes.State {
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

extension Datadog.SecurityMonitoringSignalTriageAttributes {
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

extension Datadog.SecurityMonitoringSignalTriageAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case archived
        case underReview
        case other(String)
    }
}
