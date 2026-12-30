public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyFunnelStepGroup: Hashable, Sendable, JSON.Coded {
        public var conversionCount: Int64
        public var groupTags: [String]
        public var value: Double
        public var elapsedTimeToNextStep: Datadog.ProductAnalyticsElapsedTime?

        public init(conversionCount: Int64, groupTags: [String], value: Double, elapsedTimeToNextStep: Datadog.ProductAnalyticsElapsedTime? = nil) {
            self.conversionCount = conversionCount
            self.groupTags = groupTags
            self.value = value
            self.elapsedTimeToNextStep = elapsedTimeToNextStep
        }
    }
}
