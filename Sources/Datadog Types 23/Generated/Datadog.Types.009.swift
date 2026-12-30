public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSharedDashboardsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SharedDashboardResponse]
        public var included: [Datadog.SharedDashboardIncluded]

        public init(data: [Datadog.SharedDashboardResponse], included: [Datadog.SharedDashboardIncluded]) {
            self.data = data
            self.included = included
        }
    }
}
