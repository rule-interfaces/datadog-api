import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileTestConfig: Hashable, Sendable, JSON.Coded {
        @Named("initialApplicationArguments")
        public var initialApplicationArguments: [String: String]?
        public var variables: [Datadog.SyntheticsConfigVariable]?

        public init(initialApplicationArguments: [String: String]? = nil, variables: [Datadog.SyntheticsConfigVariable]? = nil) {
            self.initialApplicationArguments = initialApplicationArguments
            self.variables = variables
        }
    }
}
