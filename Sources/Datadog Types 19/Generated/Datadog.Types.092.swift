public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporaryGrantRequestResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporaryGrantRequestData

        public init(data: Datadog.TemporaryGrantRequestData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotasListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.UsageQuotaResponseData]
        public var meta: Datadog.UsageQuotasResponseMeta

        public init(data: [Datadog.UsageQuotaResponseData], meta: Datadog.UsageQuotasResponseMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
