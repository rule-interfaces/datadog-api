public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAnalyticsRetentionListResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var records: [JSON]?
        public var retentionEntity: String?

        public init(records: [JSON]? = nil, retentionEntity: String? = nil) {
            self.records = records
            self.retentionEntity = retentionEntity
        }
    }
}
