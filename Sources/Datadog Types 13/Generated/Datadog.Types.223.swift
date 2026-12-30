public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMProductScales: Hashable, Sendable, JSON.Coded {
        public var productAnalyticsRetentionScale: Datadog.RUMProductAnalyticsRetentionScale?
        public var rumEventProcessingScale: Datadog.RUMEventProcessingScale?

        public init(productAnalyticsRetentionScale: Datadog.RUMProductAnalyticsRetentionScale? = nil, rumEventProcessingScale: Datadog.RUMEventProcessingScale? = nil) {
            self.productAnalyticsRetentionScale = productAnalyticsRetentionScale
            self.rumEventProcessingScale = rumEventProcessingScale
        }
    }
}
