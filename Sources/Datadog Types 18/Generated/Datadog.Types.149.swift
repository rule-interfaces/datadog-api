public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorOptionsSchedulingOptions: Hashable, Sendable, JSON.Coded {
        public var customSchedule: Datadog.MonitorOptionsCustomSchedule?
        public var evaluationWindow: Datadog.MonitorOptionsSchedulingOptionsEvaluationWindow?

        public init(customSchedule: Datadog.MonitorOptionsCustomSchedule? = nil, evaluationWindow: Datadog.MonitorOptionsSchedulingOptionsEvaluationWindow? = nil) {
            self.customSchedule = customSchedule
            self.evaluationWindow = evaluationWindow
        }
    }
}
