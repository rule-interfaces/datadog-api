public import Coder
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_7
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationAttributes: Hashable, Sendable, JSON.Coded {
        public var conclusion: String?
        public var contextKnowledge: [Datadog.SecurityAgentInvestigationContextKnowledge]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var keyEntities: Datadog.SecurityAgentInvestigationKeyEntities?
        public var keyEvidence: [Datadog.SecurityAgentInvestigationKeyEvidence]?
        public var processLineage: [Datadog.SecurityAgentInvestigationProcessLineage]?
        public var responseSuggestions: Datadog.SecurityAgentInvestigationResponseSuggestions?
        public var ruleId: String?
        public var signal: Datadog.SecurityAgentInvestigationSignal?
        public var signalId: String?
        public var signalOccurrences: Datadog.SecurityAgentInvestigationSignalOccurrences?
        public var state: Datadog.SecurityAgentInvestigationAttributes.State?
        public var stepDetails: [Datadog.SecurityAgentInvestigationStepDetail]?
        public var steps: [Datadog.SecurityAgentInvestigationStep]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var verdict: Datadog.SecurityAgentInvestigationAttributes.Verdict?
        public var verdictCategory: String?
        public var verdictReasoning: String?

        public init(
            conclusion: String? = nil,
            contextKnowledge: [Datadog.SecurityAgentInvestigationContextKnowledge]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            keyEntities: Datadog.SecurityAgentInvestigationKeyEntities? = nil,
            keyEvidence: [Datadog.SecurityAgentInvestigationKeyEvidence]? = nil,
            processLineage: [Datadog.SecurityAgentInvestigationProcessLineage]? = nil,
            responseSuggestions: Datadog.SecurityAgentInvestigationResponseSuggestions? = nil,
            ruleId: String? = nil,
            signal: Datadog.SecurityAgentInvestigationSignal? = nil,
            signalId: String? = nil,
            signalOccurrences: Datadog.SecurityAgentInvestigationSignalOccurrences? = nil,
            state: Datadog.SecurityAgentInvestigationAttributes.State? = nil,
            stepDetails: [Datadog.SecurityAgentInvestigationStepDetail]? = nil,
            steps: [Datadog.SecurityAgentInvestigationStep]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            verdict: Datadog.SecurityAgentInvestigationAttributes.Verdict? = nil,
            verdictCategory: String? = nil,
            verdictReasoning: String? = nil
        ) {
            self.conclusion = conclusion
            self.contextKnowledge = contextKnowledge
            self.createdAt = createdAt
            self.keyEntities = keyEntities
            self.keyEvidence = keyEvidence
            self.processLineage = processLineage
            self.responseSuggestions = responseSuggestions
            self.ruleId = ruleId
            self.signal = signal
            self.signalId = signalId
            self.signalOccurrences = signalOccurrences
            self.state = state
            self.stepDetails = stepDetails
            self.steps = steps
            self.updatedAt = updatedAt
            self.verdict = verdict
            self.verdictCategory = verdictCategory
            self.verdictReasoning = verdictReasoning
        }
    }
}

extension Datadog.SecurityAgentInvestigationAttributes.State {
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

extension Datadog.SecurityAgentInvestigationAttributes.Verdict {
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

extension Datadog.SecurityAgentInvestigationAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case investigating
        case completed
        case failed
        case other(String)
    }
}

extension Datadog.SecurityAgentInvestigationAttributes {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case benign
        case suspicious
        case malicious
        case other(String)
    }
}
