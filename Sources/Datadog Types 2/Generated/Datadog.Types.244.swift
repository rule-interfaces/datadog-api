public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataExportConfig: Hashable, Sendable, JSON.Coded {
        public var bucketName: String
        public var bucketRegion: String
        public var reportName: String
        public var reportPrefix: String
        public var reportType: String

        public init(bucketName: String, bucketRegion: String, reportName: String, reportPrefix: String, reportType: String) {
            self.bucketName = bucketName
            self.bucketRegion = bucketRegion
            self.reportName = reportName
            self.reportPrefix = reportPrefix
            self.reportType = reportType
        }
    }
}
