public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsListTestsResponse: Hashable, Sendable, JSON.Coded {
        public var tests: [Datadog.SyntheticsTestDetailsWithoutSteps]?

        public init(tests: [Datadog.SyntheticsTestDetailsWithoutSteps]? = nil) {
            self.tests = tests
        }
    }
}
