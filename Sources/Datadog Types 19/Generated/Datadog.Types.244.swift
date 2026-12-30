public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTestConfig: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsNetworkAssertion]?
        public var request: Datadog.SyntheticsNetworkTestRequest?

        public init(assertions: [Datadog.SyntheticsNetworkAssertion]? = nil, request: Datadog.SyntheticsNetworkTestRequest? = nil) {
            self.assertions = assertions
            self.request = request
        }
    }
}
