public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleFailures: Hashable, Sendable, JSON.Coded {
        public var faultyApmResources: [String]
        public var monitors: [Datadog.DeploymentGateRuleFailureMonitor]
        public var narratives: [Datadog.DeploymentGateRuleFailureNarrative]
        public var evidence: [Datadog.DeploymentGateRuleFailureEvidence]?
        public var evidenceTruncated: Bool?
        public var relevantSignals: [String]?

        public init(
            faultyApmResources: [String],
            monitors: [Datadog.DeploymentGateRuleFailureMonitor],
            narratives: [Datadog.DeploymentGateRuleFailureNarrative],
            evidence: [Datadog.DeploymentGateRuleFailureEvidence]? = nil,
            evidenceTruncated: Bool? = nil,
            relevantSignals: [String]? = nil
        ) {
            self.faultyApmResources = faultyApmResources
            self.monitors = monitors
            self.narratives = narratives
            self.evidence = evidence
            self.evidenceTruncated = evidenceTruncated
            self.relevantSignals = relevantSignals
        }
    }
}
