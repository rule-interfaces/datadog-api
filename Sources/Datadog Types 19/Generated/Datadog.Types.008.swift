public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateCustomFrameworkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FrameworkHandleAndVersionResponseData

        public init(data: Datadog.FrameworkHandleAndVersionResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResourceEvaluationFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateResourceEvaluationFiltersResponseData

        public init(data: Datadog.UpdateResourceEvaluationFiltersResponseData) {
            self.data = data
        }
    }
}
