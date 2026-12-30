import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsBrowserTestConfig: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsAssertion]
        public var request: Datadog.SyntheticsTestRequest
        @Named("configVariables")
        public var configVariables: [Datadog.SyntheticsConfigVariable]?
        @Named("setCookie")
        public var setCookie: String?
        public var variables: [Datadog.SyntheticsBrowserVariable]?

        @inline(never)
        public init(
            assertions: [Datadog.SyntheticsAssertion],
            request: Datadog.SyntheticsTestRequest,
            configVariables: [Datadog.SyntheticsConfigVariable]? = nil,
            setCookie: String? = nil,
            variables: [Datadog.SyntheticsBrowserVariable]? = nil
        ) {
            self.assertions = assertions
            self.request = request
            self.configVariables = configVariables
            self.setCookie = setCookie
            self.variables = variables
        }
    }
}
