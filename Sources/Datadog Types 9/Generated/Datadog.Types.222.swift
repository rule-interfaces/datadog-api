public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedResource: Hashable, Sendable, JSON.Coded {
        public var avgDurationMs: Double
        public var avgStartTimeMs: Double
        public var cacheHitRatePct: Double
        public var cachedCount: Int32
        public var downloadedCount: Int32
        public var loadFrequencyPct: Double
        public var localCacheCount: Int32
        public var maxDurationMs: Double
        public var medianDurationMs: Double
        public var minDurationMs: Double
        public var nonBlockingCount: Int32
        public var p75DurationMs: Double
        public var p95DurationMs: Double
        public var renderBlockingCount: Int32
        public var renderBlockingPct: Double
        public var resourceUrlPathGroup: String
        public var serverValidatedCacheCount: Int32
        public var timingBreakdown: Datadog.AggregatedResourceTimingBreakdown
        public var totalRequests: Int32
        public var viewsWithResource: Int32
        public var globalP75DurationMs: Double?
        public var globalViewNameCount: Int32?
        public var globalViewNamePct: Double?
        public var httpMethod: String?
        public var resourceType: String?

        public init(
            avgDurationMs: Double,
            avgStartTimeMs: Double,
            cacheHitRatePct: Double,
            cachedCount: Int32,
            downloadedCount: Int32,
            loadFrequencyPct: Double,
            localCacheCount: Int32,
            maxDurationMs: Double,
            medianDurationMs: Double,
            minDurationMs: Double,
            nonBlockingCount: Int32,
            p75DurationMs: Double,
            p95DurationMs: Double,
            renderBlockingCount: Int32,
            renderBlockingPct: Double,
            resourceUrlPathGroup: String,
            serverValidatedCacheCount: Int32,
            timingBreakdown: Datadog.AggregatedResourceTimingBreakdown,
            totalRequests: Int32,
            viewsWithResource: Int32,
            globalP75DurationMs: Double? = nil,
            globalViewNameCount: Int32? = nil,
            globalViewNamePct: Double? = nil,
            httpMethod: String? = nil,
            resourceType: String? = nil
        ) {
            self.avgDurationMs = avgDurationMs
            self.avgStartTimeMs = avgStartTimeMs
            self.cacheHitRatePct = cacheHitRatePct
            self.cachedCount = cachedCount
            self.downloadedCount = downloadedCount
            self.loadFrequencyPct = loadFrequencyPct
            self.localCacheCount = localCacheCount
            self.maxDurationMs = maxDurationMs
            self.medianDurationMs = medianDurationMs
            self.minDurationMs = minDurationMs
            self.nonBlockingCount = nonBlockingCount
            self.p75DurationMs = p75DurationMs
            self.p95DurationMs = p95DurationMs
            self.renderBlockingCount = renderBlockingCount
            self.renderBlockingPct = renderBlockingPct
            self.resourceUrlPathGroup = resourceUrlPathGroup
            self.serverValidatedCacheCount = serverValidatedCacheCount
            self.timingBreakdown = timingBreakdown
            self.totalRequests = totalRequests
            self.viewsWithResource = viewsWithResource
            self.globalP75DurationMs = globalP75DurationMs
            self.globalViewNameCount = globalViewNameCount
            self.globalViewNamePct = globalViewNamePct
            self.httpMethod = httpMethod
            self.resourceType = resourceType
        }
    }
}
