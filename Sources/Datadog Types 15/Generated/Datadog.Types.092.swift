public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var ccmConfig: Datadog.AWSCcmConfig

        public init(ccmConfig: Datadog.AWSCcmConfig) {
            self.ccmConfig = ccmConfig
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSMetricNameFilterPreviewRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var metricNameFilters: [Datadog.AWSMetricNameFilters]

        public init(metricNameFilters: [Datadog.AWSMetricNameFilters]) {
            self.metricNameFilters = metricNameFilters
        }
    }
}
