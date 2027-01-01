public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteRuleAction: Hashable, Sendable, JSON.Coded {
        public var reason: Datadog.MuteRuleAction.Reason
        public var expireAt: Int64?
        public var reasonDescription: String?

        public init(reason: Datadog.MuteRuleAction.Reason, expireAt: Int64? = nil, reasonDescription: String? = nil) {
            self.reason = reason
            self.expireAt = expireAt
            self.reasonDescription = reasonDescription
        }
    }
}

extension Datadog.MuteRuleAction.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "duplicate": .duplicate
            case "false_positive": .falsePositive
            case "no_fix": .noFix
            case "other": .other
            case "pending_fix": .pendingFix
            case "risk_accepted": .riskAccepted
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .duplicate: "duplicate"
        case .falsePositive: "false_positive"
        case .noFix: "no_fix"
        case .other: "other"
        case .pendingFix: "pending_fix"
        case .riskAccepted: "risk_accepted"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.MuteRuleAction {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case duplicate
        case falsePositive
        case noFix
        case other
        case pendingFix
        case riskAccepted
        case otherValue(String)
    }
}
