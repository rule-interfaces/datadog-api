public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsJourneyAudienceSegmentQuery: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var segmentId: String

        public init(name: String, segmentId: String) {
            self.name = name
            self.segmentId = segmentId
        }
    }
}
