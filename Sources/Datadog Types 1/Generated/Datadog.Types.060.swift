public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigValidationRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var bucketName: String
        public var bucketRegion: String
        public var reportName: String
        public var reportPrefix: String?

        public init(accountId: String, bucketName: String, bucketRegion: String, reportName: String, reportPrefix: String? = nil) {
            self.accountId = accountId
            self.bucketName = bucketName
            self.bucketRegion = bucketRegion
            self.reportName = reportName
            self.reportPrefix = reportPrefix
        }
    }
}
