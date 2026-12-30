public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedResourceTimingBreakdown: Hashable, Sendable, JSON.Coded {
        public var avgConnectMs: Double
        public var avgDnsMs: Double
        public var avgDownloadMs: Double
        public var avgFirstByteMs: Double
        public var avgRedirectMs: Double
        public var avgSslMs: Double

        public init(avgConnectMs: Double, avgDnsMs: Double, avgDownloadMs: Double, avgFirstByteMs: Double, avgRedirectMs: Double, avgSslMs: Double) {
            self.avgConnectMs = avgConnectMs
            self.avgDnsMs = avgDnsMs
            self.avgDownloadMs = avgDownloadMs
            self.avgFirstByteMs = avgFirstByteMs
            self.avgRedirectMs = avgRedirectMs
            self.avgSslMs = avgSslMs
        }
    }
}
