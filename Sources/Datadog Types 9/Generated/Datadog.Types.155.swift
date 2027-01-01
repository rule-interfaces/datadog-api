public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCurConfigResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var accountFilters: Datadog.AwsCurConfigResponseDataAttributesAccountFilters?
        public var accountId: String?
        public var bucketName: String?
        public var bucketRegion: String?
        public var createdAt: String?
        public var errorMessages: [String]?
        public var months: Int64?
        public var reportName: String?
        public var reportPrefix: String?
        public var status: String?
        public var statusUpdatedAt: String?
        public var updatedAt: String?

        public init(
            accountFilters: Datadog.AwsCurConfigResponseDataAttributesAccountFilters? = nil,
            accountId: String? = nil,
            bucketName: String? = nil,
            bucketRegion: String? = nil,
            createdAt: String? = nil,
            errorMessages: [String]? = nil,
            months: Int64? = nil,
            reportName: String? = nil,
            reportPrefix: String? = nil,
            status: String? = nil,
            statusUpdatedAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.accountFilters = accountFilters
            self.accountId = accountId
            self.bucketName = bucketName
            self.bucketRegion = bucketRegion
            self.createdAt = createdAt
            self.errorMessages = errorMessages
            self.months = months
            self.reportName = reportName
            self.reportPrefix = reportPrefix
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
        }
    }
}
