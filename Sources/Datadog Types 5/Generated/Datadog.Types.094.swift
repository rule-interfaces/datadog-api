public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleOptions: Hashable, Sendable, JSON.Coded {
        public var isThreaded: Bool

        public init(isThreaded: Bool) {
            self.isThreaded = isThreaded
        }
    }
}
