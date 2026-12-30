public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AggregatedWaterfallResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var from: Int64
        public var resources: [Datadog.AggregatedResource]
        public var sampledViewIds: [String]
        public var to: Int64
        public var totalCacheHitRatePct: Double
        public var viewCount: Int32
        public var viewName: String
        public var criteria: Datadog.AggregatedWaterfallResponseAttributesCriteria?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            from: Int64,
            resources: [Datadog.AggregatedResource],
            sampledViewIds: [String],
            to: Int64,
            totalCacheHitRatePct: Double,
            viewCount: Int32,
            viewName: String,
            criteria: Datadog.AggregatedWaterfallResponseAttributesCriteria? = nil
        ) {
            self.applicationId = applicationId
            self.from = from
            self.resources = resources
            self.sampledViewIds = sampledViewIds
            self.to = to
            self.totalCacheHitRatePct = totalCacheHitRatePct
            self.viewCount = viewCount
            self.viewName = viewName
            self.criteria = criteria
        }
    }
}
