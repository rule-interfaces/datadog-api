import Coder_Macros
public import Datadog_Types
public import Datadog_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts14.V1.SecurityAnalytics.Signals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct State: State.Interface, Sendable {
        public protocol Interface {
            func update(signalId: String, _ request: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update) async throws(Datadog.Failure) -> Datadog.SuccessfulSignalUpdateResponse
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State: HTTP.Interface {}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/security_analytics/signals"
        \.signalId
        "state"
        HTTP.Body.json(DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.self)
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State {
    public enum Request {}
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var state: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.State
        @Named("archiveComment")
        public var archiveComment: String?
        @Named("archiveReason")
        public var archiveReason: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.ArchiveReason?
        public var version: Int64?

        public init(
            state: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.State,
            archiveComment: String? = nil,
            archiveReason: DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.ArchiveReason? = nil,
            version: Int64? = nil
        ) {
            self.state = state
            self.archiveComment = archiveComment
            self.archiveReason = archiveReason
            self.version = version
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.ArchiveReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "false_positive": .falsePositive
            case "testing_or_maintenance": .testingOrMaintenance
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
        case .investigatedCaseOpened: "investigated_case_opened"
        case .truePositiveBenign: "true_positive_benign"
        case .truePositiveMalicious: "true_positive_malicious"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update.State {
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

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update {
    public enum ArchiveReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case falsePositive
        case testingOrMaintenance
        case investigatedCaseOpened
        case truePositiveBenign
        case truePositiveMalicious
        case other
        case otherValue(String)
    }
}

extension DatadogContracts14.V1.SecurityAnalytics.Signals.State.Request.Update {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case archived
        case underReview
        case other(String)
    }
}
