public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyUsageAttributionBody: Hashable, Sendable, JSON.Coded {
        public var month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var orgName: String?
        public var publicId: String?
        public var region: String?
        public var tagConfigSource: String?
        public var tags: [String: [String]]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var values: Datadog.MonthlyUsageAttributionValues?

        @inline(never)
        public init(
            month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            orgName: String? = nil,
            publicId: String? = nil,
            region: String? = nil,
            tagConfigSource: String? = nil,
            tags: [String: [String]]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            values: Datadog.MonthlyUsageAttributionValues? = nil
        ) {
            self.month = month
            self.orgName = orgName
            self.publicId = publicId
            self.region = region
            self.tagConfigSource = tagConfigSource
            self.tags = tags
            self.updatedAt = updatedAt
            self.values = values
        }
    }
}
