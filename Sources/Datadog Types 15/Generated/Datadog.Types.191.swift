public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPITestResultShortResult: Hashable, Sendable, JSON.Coded {
        public var passed: Bool?
        public var timings: Datadog.SyntheticsTiming?

        public init(passed: Bool? = nil, timings: Datadog.SyntheticsTiming? = nil) {
            self.passed = passed
            self.timings = timings
        }
    }
}
