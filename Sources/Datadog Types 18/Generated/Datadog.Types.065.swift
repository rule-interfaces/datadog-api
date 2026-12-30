public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryCountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRecoveryCountResponseData

        public init(data: Datadog.RUMRecoveryCountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRecoveryBatchListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.RUMRecoveryBatchListData]
        public var meta: Datadog.RUMRecoveryBatchListMeta

        public init(data: [Datadog.RUMRecoveryBatchListData], meta: Datadog.RUMRecoveryBatchListMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
