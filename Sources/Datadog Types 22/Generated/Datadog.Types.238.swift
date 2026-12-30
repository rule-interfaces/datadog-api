public import Coder
public import Datadog_Types_1
public import Datadog_Types_20
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AggregatedLongTasksResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var from: Int64
        public var longTasksByInvokerType: [Datadog.AggregatedLongTasksByInvokerType]
        public var sampledViewIds: [String]
        public var to: Int64
        public var viewCount: Int32
        public var viewName: String
        public var criteria: Datadog.AggregatedLongTasksResponseAttributesCriteria?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            from: Int64,
            longTasksByInvokerType: [Datadog.AggregatedLongTasksByInvokerType],
            sampledViewIds: [String],
            to: Int64,
            viewCount: Int32,
            viewName: String,
            criteria: Datadog.AggregatedLongTasksResponseAttributesCriteria? = nil
        ) {
            self.applicationId = applicationId
            self.from = from
            self.longTasksByInvokerType = longTasksByInvokerType
            self.sampledViewIds = sampledViewIds
            self.to = to
            self.viewCount = viewCount
            self.viewName = viewName
            self.criteria = criteria
        }
    }
}
