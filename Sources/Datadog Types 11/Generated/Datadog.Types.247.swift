public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EscalationPolicyStepTargetConfig: Hashable, Sendable, JSON.Coded {
        public var schedule: Datadog.EscalationPolicyStepTargetConfigSchedule?

        public init(schedule: Datadog.EscalationPolicyStepTargetConfigSchedule? = nil) {
            self.schedule = schedule
        }
    }
}
