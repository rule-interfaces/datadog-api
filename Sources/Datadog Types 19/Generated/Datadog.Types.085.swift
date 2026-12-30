public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestParentSuitesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SyntheticsTestParentSuiteData]?

        public init(data: [Datadog.SyntheticsTestParentSuiteData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetStatusRespArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RulesetStatusRespData]

        public init(data: [Datadog.RulesetStatusRespData]) {
            self.data = data
        }
    }
}
