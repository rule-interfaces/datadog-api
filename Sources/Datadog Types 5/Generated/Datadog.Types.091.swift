public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorNotificationRuleBundleConfig: Hashable, Sendable, JSON.Coded {
        public var duration: Int32?
        public var enabled: Bool?

        public init(duration: Int32? = nil, enabled: Bool? = nil) {
            self.duration = duration
            self.enabled = enabled
        }
    }
}
