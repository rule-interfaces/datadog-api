public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagApprovalRequiredResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FeatureFlagApprovalRequired

        public init(data: Datadog.FeatureFlagApprovalRequired) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAllocationsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AllocationDataResponse]

        public init(data: [Datadog.AllocationDataResponse]) {
            self.data = data
        }
    }
}
