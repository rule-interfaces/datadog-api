public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnCallPageLiveCallOver: Hashable, Sendable, JSON.Coded {
        public var outcome: Datadog.OnCallPageLiveCallOver.Outcome?
        public var supportHoursStartAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(outcome: Datadog.OnCallPageLiveCallOver.Outcome? = nil, supportHoursStartAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.outcome = outcome
            self.supportHoursStartAt = supportHoursStartAt
        }
    }
}

extension Datadog.OnCallPageLiveCallOver.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success_call_answered": .successCallAnswered
            case "failure_no_responder": .failureNoResponder
            case "failure_caller_abandoned": .failureCallerAbandoned
            case "failure_outside_support_hours": .failureOutsideSupportHours
            case "failure_internal_error": .failureInternalError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .successCallAnswered: "success_call_answered"
        case .failureNoResponder: "failure_no_responder"
        case .failureCallerAbandoned: "failure_caller_abandoned"
        case .failureOutsideSupportHours: "failure_outside_support_hours"
        case .failureInternalError: "failure_internal_error"
        case .other(let value): value
        }
    }
}

extension Datadog.OnCallPageLiveCallOver {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case successCallAnswered
        case failureNoResponder
        case failureCallerAbandoned
        case failureOutsideSupportHours
        case failureInternalError
        case other(String)
    }
}
