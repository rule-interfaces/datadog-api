public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IoCTriageEvent: Hashable, Sendable, JSON.Coded {
        public var triageState: Datadog.IoCTriageEvent.TriageState?
        public var triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var triagedBy: String?

        public init(triageState: Datadog.IoCTriageEvent.TriageState? = nil, triagedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, triagedBy: String? = nil) {
            self.triageState = triageState
            self.triagedAt = triagedAt
            self.triagedBy = triagedBy
        }
    }
}

extension Datadog.IoCTriageEvent.TriageState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_reviewed": .notReviewed
            case "reviewed": .reviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notReviewed: "not_reviewed"
        case .reviewed: "reviewed"
        case .other(let value): value
        }
    }
}

extension Datadog.IoCTriageEvent {
    public enum TriageState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notReviewed
        case reviewed
        case other(String)
    }
}
