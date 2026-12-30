public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipHistoryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipHistoryData

        public init(data: Datadog.OwnershipHistoryData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceListResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OwnershipInferenceListData

        public init(data: Datadog.OwnershipInferenceListData) {
            self.data = data
        }
    }
}
