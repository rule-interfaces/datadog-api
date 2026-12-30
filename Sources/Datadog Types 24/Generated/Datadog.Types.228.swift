public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestResultFullCheck: Hashable, Sendable, JSON.Coded {
        public var config: Datadog.SyntheticsTestConfig

        @inline(never)
        public init(config: Datadog.SyntheticsTestConfig) {
            self.config = config
        }
    }
}
