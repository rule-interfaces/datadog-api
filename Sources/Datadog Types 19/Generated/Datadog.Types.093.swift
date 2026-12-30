public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotasBulkResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UsageQuotaBulkResultData]

        public init(data: [Datadog.UsageQuotaBulkResultData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UsageQuotaResponseData

        public init(data: Datadog.UsageQuotaResponseData) {
            self.data = data
        }
    }
}
