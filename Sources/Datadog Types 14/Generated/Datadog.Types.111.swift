import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleSequenceDetectionOptions: Hashable, Sendable, JSON.Coded {
        @Named("stepTransitions")
        public var stepTransitions: [Datadog.SecurityMonitoringRuleSequenceDetectionStepTransition]?
        public var steps: [Datadog.SecurityMonitoringRuleSequenceDetectionStep]?

        public init(stepTransitions: [Datadog.SecurityMonitoringRuleSequenceDetectionStepTransition]? = nil, steps: [Datadog.SecurityMonitoringRuleSequenceDetectionStep]? = nil) {
            self.stepTransitions = stepTransitions
            self.steps = steps
        }
    }
}
