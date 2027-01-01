public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1ProductAnalyticsAudienceSegmentSubquery: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var segmentId: String?

        public init(name: String? = nil, segmentId: String? = nil) {
            self.name = name
            self.segmentId = segmentId
        }
    }
}
