public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationsListMeta: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64
        public var reason: Datadog.SecurityAgentInvestigationsListMeta.Reason?

        public init(totalCount: Int64, reason: Datadog.SecurityAgentInvestigationsListMeta.Reason? = nil) {
            self.totalCount = totalCount
            self.reason = reason
        }
    }
}

extension Datadog.SecurityAgentInvestigationsListMeta.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investigation_not_started": .investigationNotStarted
            case "not_investigated": .notInvestigated
            case "rule_not_enabled": .ruleNotEnabled
            case "signal_not_found": .signalNotFound
            case "org_not_activated": .orgNotActivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investigationNotStarted: "investigation_not_started"
        case .notInvestigated: "not_investigated"
        case .ruleNotEnabled: "rule_not_enabled"
        case .signalNotFound: "signal_not_found"
        case .orgNotActivated: "org_not_activated"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentInvestigationsListMeta {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigationNotStarted
        case notInvestigated
        case ruleNotEnabled
        case signalNotFound
        case orgNotActivated
        case other(String)
    }
}
