public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCustomFrameworkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FullCustomFrameworkData

        public init(data: Datadog.FullCustomFrameworkData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleBasedViewResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RuleBasedViewData

        public init(data: Datadog.RuleBasedViewData) {
            self.data = data
        }
    }
}
