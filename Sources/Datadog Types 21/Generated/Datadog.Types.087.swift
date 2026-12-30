public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMRetentionQuotaConfigData

        public init(data: Datadog.RUMRetentionQuotaConfigData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMTimeseriesResource

        public init(data: Datadog.RUMTimeseriesResource) {
            self.data = data
        }
    }
}
