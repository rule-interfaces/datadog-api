public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MuteFindingsMuteAttributes: Hashable, Sendable, JSON.Coded {
        public var isMuted: Bool
        public var reason: Datadog.MuteFindingsMuteAttributes.Reason
        public var description: String?
        public var expireAt: Int64?

        public init(isMuted: Bool, reason: Datadog.MuteFindingsMuteAttributes.Reason, description: String? = nil, expireAt: Int64? = nil) {
            self.isMuted = isMuted
            self.reason = reason
            self.description = description
            self.expireAt = expireAt
        }
    }
}

extension Datadog.MuteFindingsMuteAttributes.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_FIX": .pendingFix
            case "FALSE_POSITIVE": .falsePositive
            case "OTHER": .other
            case "NO_FIX": .noFix
            case "DUPLICATE": .duplicate
            case "RISK_ACCEPTED": .riskAccepted
            case "NO_PENDING_FIX": .noPendingFix
            case "HUMAN_ERROR": .humanError
            case "NO_LONGER_ACCEPTED_RISK": .noLongerAcceptedRisk
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingFix: "PENDING_FIX"
        case .falsePositive: "FALSE_POSITIVE"
        case .other: "OTHER"
        case .noFix: "NO_FIX"
        case .duplicate: "DUPLICATE"
        case .riskAccepted: "RISK_ACCEPTED"
        case .noPendingFix: "NO_PENDING_FIX"
        case .humanError: "HUMAN_ERROR"
        case .noLongerAcceptedRisk: "NO_LONGER_ACCEPTED_RISK"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.MuteFindingsMuteAttributes {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingFix
        case falsePositive
        case other
        case noFix
        case duplicate
        case riskAccepted
        case noPendingFix
        case humanError
        case noLongerAcceptedRisk
        case otherValue(String)
    }
}
