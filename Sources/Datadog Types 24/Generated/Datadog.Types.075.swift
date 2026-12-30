public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemporalCloudOpenMetricsIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData

        public init(data: Datadog.TemporalCloudOpenMetricsIntegrationAccountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TwilioIntegrationAccountResponseData]

        public init(data: [Datadog.TwilioIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}
