public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TwilioIntegrationAccountResponseData

        public init(data: Datadog.TwilioIntegrationAccountResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSMetricNameFilterPreviewResponseData

        public init(data: Datadog.AWSMetricNameFilterPreviewResponseData) {
            self.data = data
        }
    }
}
