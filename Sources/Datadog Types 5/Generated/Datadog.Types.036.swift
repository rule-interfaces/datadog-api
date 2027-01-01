public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorThresholdWindowOptions: Hashable, Sendable, JSON.Coded {
        public var recoveryWindow: String?
        public var triggerWindow: String?

        public init(recoveryWindow: String? = nil, triggerWindow: String? = nil) {
            self.recoveryWindow = recoveryWindow
            self.triggerWindow = triggerWindow
        }
    }
}
