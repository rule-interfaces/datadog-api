public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var bucketName: String
        public var bucketRegion: String
        public var reportName: String
        public var reportPrefix: String
        public var status: String
        public var accountFilters: Datadog.AccountFilteringConfig?
        public var createdAt: String?
        public var errorMessages: [String]?
        public var months: Int32?
        public var statusUpdatedAt: String?
        public var updatedAt: String?

        public init(
            accountId: String,
            bucketName: String,
            bucketRegion: String,
            reportName: String,
            reportPrefix: String,
            status: String,
            accountFilters: Datadog.AccountFilteringConfig? = nil,
            createdAt: String? = nil,
            errorMessages: [String]? = nil,
            months: Int32? = nil,
            statusUpdatedAt: String? = nil,
            updatedAt: String? = nil
        ) {
            self.accountId = accountId
            self.bucketName = bucketName
            self.bucketRegion = bucketRegion
            self.reportName = reportName
            self.reportPrefix = reportPrefix
            self.status = status
            self.accountFilters = accountFilters
            self.createdAt = createdAt
            self.errorMessages = errorMessages
            self.months = months
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
        }
    }
}
