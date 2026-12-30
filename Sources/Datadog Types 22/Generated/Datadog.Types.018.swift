public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Budget]

        public init(data: [Datadog.Budget]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CommitmentsListResponseData

        public init(data: Datadog.CommitmentsListResponseData) {
            self.data = data
        }
    }
}
