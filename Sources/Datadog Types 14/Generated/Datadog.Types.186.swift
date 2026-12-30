public import Coder
public import Datadog_Types_1
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationListItemAttributes: Hashable, Sendable, JSON.Coded {
        public var isLatest: Bool
        public var ruleId: String
        public var signalId: String
        public var state: Datadog.SecurityAgentInvestigationListItemAttributes.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var signal: Datadog.SecurityAgentInvestigationSignal?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verdict: Datadog.SecurityAgentInvestigationListItemAttributes.Verdict?

        public init(
            isLatest: Bool,
            ruleId: String,
            signalId: String,
            state: Datadog.SecurityAgentInvestigationListItemAttributes.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            signal: Datadog.SecurityAgentInvestigationSignal? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verdict: Datadog.SecurityAgentInvestigationListItemAttributes.Verdict? = nil
        ) {
            self.isLatest = isLatest
            self.ruleId = ruleId
            self.signalId = signalId
            self.state = state
            self.createdAt = createdAt
            self.signal = signal
            self.updatedAt = updatedAt
            self.verdict = verdict
        }
    }
}

extension Datadog.SecurityAgentInvestigationListItemAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "investigating": .investigating
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .investigating: "investigating"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentInvestigationListItemAttributes.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "benign": .benign
            case "suspicious": .suspicious
            case "malicious": .malicious
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .benign: "benign"
        case .suspicious: "suspicious"
        case .malicious: "malicious"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentInvestigationListItemAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case completed
        case failed
        case other(String)
    }
}

extension Datadog.SecurityAgentInvestigationListItemAttributes {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case benign
        case suspicious
        case malicious
        case other(String)
    }
}
