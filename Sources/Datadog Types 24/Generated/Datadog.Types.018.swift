public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ArbitraryRuleResponseData?

        public init(data: Datadog.ArbitraryRuleResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsCoverageScalarResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsCoverageScalarResponseData

        public init(data: Datadog.CommitmentsCoverageScalarResponseData) {
            self.data = data
        }
    }
}
