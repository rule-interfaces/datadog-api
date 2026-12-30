public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedWaterfallRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var from: Int64
        public var sampleSize: Int32
        public var to: Int64
        public var viewName: String
        public var criteria: Datadog.AggregatedWaterfallPerformanceCriteria?
        public var filter: String?
        public var includeGlobalAppearance: Bool?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            from: Int64,
            sampleSize: Int32,
            to: Int64,
            viewName: String,
            criteria: Datadog.AggregatedWaterfallPerformanceCriteria? = nil,
            filter: String? = nil,
            includeGlobalAppearance: Bool? = nil
        ) {
            self.applicationId = applicationId
            self.from = from
            self.sampleSize = sampleSize
            self.to = to
            self.viewName = viewName
            self.criteria = criteria
            self.filter = filter
            self.includeGlobalAppearance = includeGlobalAppearance
        }
    }
}
