public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationFlakyTestsManagementPoliciesAutoQuarantineRule: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var windowSeconds: Int64?

        public init(enabled: Bool? = nil, windowSeconds: Int64? = nil) {
            self.enabled = enabled
            self.windowSeconds = windowSeconds
        }
    }
}
