public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelStep: Hashable, Sendable, JSON.Coded {
        public var label: String
        public var unit: String
        public var value: Double
        public var elapsedTimeToNextStep: Datadog.ProductAnalyticsElapsedTime?
        public var groups: [Datadog.ProductAnalyticsJourneyFunnelStepGroup]?

        public init(label: String, unit: String, value: Double, elapsedTimeToNextStep: Datadog.ProductAnalyticsElapsedTime? = nil, groups: [Datadog.ProductAnalyticsJourneyFunnelStepGroup]? = nil) {
            self.label = label
            self.unit = unit
            self.value = value
            self.elapsedTimeToNextStep = elapsedTimeToNextStep
            self.groups = groups
        }
    }
}
