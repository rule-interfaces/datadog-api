public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var endToEndConversionRate: Double
        public var funnelSteps: [Datadog.ProductAnalyticsJourneyFunnelStep]
        public var endToEndElapsedTime: Datadog.ProductAnalyticsElapsedTime?
        public var initialCount: Int64?

        public init(
            endToEndConversionRate: Double,
            funnelSteps: [Datadog.ProductAnalyticsJourneyFunnelStep],
            endToEndElapsedTime: Datadog.ProductAnalyticsElapsedTime? = nil,
            initialCount: Int64? = nil
        ) {
            self.endToEndConversionRate = endToEndConversionRate
            self.funnelSteps = funnelSteps
            self.endToEndElapsedTime = endToEndElapsedTime
            self.initialCount = initialCount
        }
    }
}
