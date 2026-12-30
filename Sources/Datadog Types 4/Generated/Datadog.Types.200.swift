public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuePullRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var linkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var reason: Datadog.IssuePullRequestAttributes.Reason?
        public var url: String?

        public init(
            closedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            linkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mergedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            reason: Datadog.IssuePullRequestAttributes.Reason? = nil,
            url: String? = nil
        ) {
            self.closedAt = closedAt
            self.linkedAt = linkedAt
            self.mergedAt = mergedAt
            self.reason = reason
            self.url = url
        }
    }
}

extension Datadog.IssuePullRequestAttributes.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "fix": .fix
            case "trigger": .trigger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .fix: "fix"
        case .trigger: "trigger"
        case .other(let value): value
        }
    }
}

extension Datadog.IssuePullRequestAttributes {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case fix
        case trigger
        case other(String)
    }
}
