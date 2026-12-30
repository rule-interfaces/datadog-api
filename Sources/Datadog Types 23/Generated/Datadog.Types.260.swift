import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestConfig: Hashable, Sendable, JSON.Coded {
        public var assertions: [Datadog.SyntheticsAssertion]?
        @Named("configVariables")
        public var configVariables: [Datadog.SyntheticsConfigVariable]?
        public var request: Datadog.SyntheticsTestRequest?
        public var variables: [Datadog.SyntheticsBrowserVariable]?

        @inline(never)
        public init(
            assertions: [Datadog.SyntheticsAssertion]? = nil,
            configVariables: [Datadog.SyntheticsConfigVariable]? = nil,
            request: Datadog.SyntheticsTestRequest? = nil,
            variables: [Datadog.SyntheticsBrowserVariable]? = nil
        ) {
            self.assertions = assertions
            self.configVariables = configVariables
            self.request = request
            self.variables = variables
        }
    }
}
