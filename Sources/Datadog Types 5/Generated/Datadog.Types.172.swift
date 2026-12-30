public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorConfigPolicyDowntimePolicyCreateRequest: Hashable, Sendable, JSON.Coded {
        public var maxDurationMs: Int64

        public init(maxDurationMs: Int64) {
            self.maxDurationMs = maxDurationMs
        }
    }
}
