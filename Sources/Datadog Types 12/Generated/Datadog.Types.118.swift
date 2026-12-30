public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct MetricServerFilteringRuleMeta: Hashable, Sendable, JSON.Coded {
        public var enforcement: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var page: Datadog.MetricFilteringPagination
        public var version: Int64
        public var modifiedByHandle: String?

        public init(
            enforcement: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            page: Datadog.MetricFilteringPagination,
            version: Int64,
            modifiedByHandle: String? = nil
        ) {
            self.enforcement = enforcement
            self.modifiedAt = modifiedAt
            self.name = name
            self.page = page
            self.version = version
            self.modifiedByHandle = modifiedByHandle
        }
    }
}
