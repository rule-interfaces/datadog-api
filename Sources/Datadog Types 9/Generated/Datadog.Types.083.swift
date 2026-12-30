public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsCURConfigPostRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var bucketName: String
        public var reportName: String
        public var reportPrefix: String
        public var accountFilters: Datadog.AccountFilteringConfig?
        public var bucketRegion: String?
        public var months: Int32?

        public init(
            accountId: String,
            bucketName: String,
            reportName: String,
            reportPrefix: String,
            accountFilters: Datadog.AccountFilteringConfig? = nil,
            bucketRegion: String? = nil,
            months: Int32? = nil
        ) {
            self.accountId = accountId
            self.bucketName = bucketName
            self.reportName = reportName
            self.reportPrefix = reportPrefix
            self.accountFilters = accountFilters
            self.bucketRegion = bucketRegion
            self.months = months
        }
    }
}
