public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageLogsByIndexHour: Hashable, Sendable, JSON.Coded {
        public var eventCount: Int64?
        public var hour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var indexId: String?
        public var indexName: String?
        public var orgName: String?
        public var publicId: String?
        public var retention: Int64?

        public init(
            eventCount: Int64? = nil,
            hour: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            indexId: String? = nil,
            indexName: String? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            retention: Int64? = nil
        ) {
            self.eventCount = eventCount
            self.hour = hour
            self.indexId = indexId
            self.indexName = indexName
            self.orgName = orgName
            self.publicId = publicId
            self.retention = retention
        }
    }
}
