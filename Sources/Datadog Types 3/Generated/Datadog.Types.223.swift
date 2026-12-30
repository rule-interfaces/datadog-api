public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingMute: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var expirationDate: Int64?
        public var muted: Bool?
        public var reason: Datadog.FindingMute.Reason?
        public var startDate: Int64?
        public var uuid: String?

        public init(description: String? = nil, expirationDate: Int64? = nil, muted: Bool? = nil, reason: Datadog.FindingMute.Reason? = nil, startDate: Int64? = nil, uuid: String? = nil) {
            self.description = description
            self.expirationDate = expirationDate
            self.muted = muted
            self.reason = reason
            self.startDate = startDate
            self.uuid = uuid
        }
    }
}

extension Datadog.FindingMute.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_FIX": .pendingFix
            case "FALSE_POSITIVE": .falsePositive
            case "ACCEPTED_RISK": .acceptedRisk
            case "NO_PENDING_FIX": .noPendingFix
            case "HUMAN_ERROR": .humanError
            case "NO_LONGER_ACCEPTED_RISK": .noLongerAcceptedRisk
            case "OTHER": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingFix: "PENDING_FIX"
        case .falsePositive: "FALSE_POSITIVE"
        case .acceptedRisk: "ACCEPTED_RISK"
        case .noPendingFix: "NO_PENDING_FIX"
        case .humanError: "HUMAN_ERROR"
        case .noLongerAcceptedRisk: "NO_LONGER_ACCEPTED_RISK"
        case .other: "OTHER"
        case .otherValue(let value): value
        }
    }
}

extension Datadog.FindingMute {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingFix
        case falsePositive
        case acceptedRisk
        case noPendingFix
        case humanError
        case noLongerAcceptedRisk
        case other
        case otherValue(String)
    }
}
