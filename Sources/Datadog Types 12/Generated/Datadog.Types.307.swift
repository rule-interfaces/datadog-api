public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LongTaskStatsPerView: Hashable, Sendable, JSON.Coded {
        public var fcpBlockingTimeMs: Datadog.LongTaskMetricStats?
        public var fcpCount: Datadog.LongTaskMetricStats?
        public var inpOverlapBlockingTimeMs: Datadog.LongTaskMetricStats?
        public var inpOverlapCount: Datadog.LongTaskMetricStats?
        public var lcpBlockingTimeMs: Datadog.LongTaskMetricStats?
        public var lcpCount: Datadog.LongTaskMetricStats?
        public var loadingTimeBlockingTimeMs: Datadog.LongTaskMetricStats?
        public var loadingTimeCount: Datadog.LongTaskMetricStats?
        public var totalBlockingTimeMs: Datadog.LongTaskMetricStats?
        public var totalCount: Datadog.LongTaskMetricStats?

        public init(
            fcpBlockingTimeMs: Datadog.LongTaskMetricStats? = nil,
            fcpCount: Datadog.LongTaskMetricStats? = nil,
            inpOverlapBlockingTimeMs: Datadog.LongTaskMetricStats? = nil,
            inpOverlapCount: Datadog.LongTaskMetricStats? = nil,
            lcpBlockingTimeMs: Datadog.LongTaskMetricStats? = nil,
            lcpCount: Datadog.LongTaskMetricStats? = nil,
            loadingTimeBlockingTimeMs: Datadog.LongTaskMetricStats? = nil,
            loadingTimeCount: Datadog.LongTaskMetricStats? = nil,
            totalBlockingTimeMs: Datadog.LongTaskMetricStats? = nil,
            totalCount: Datadog.LongTaskMetricStats? = nil
        ) {
            self.fcpBlockingTimeMs = fcpBlockingTimeMs
            self.fcpCount = fcpCount
            self.inpOverlapBlockingTimeMs = inpOverlapBlockingTimeMs
            self.inpOverlapCount = inpOverlapCount
            self.lcpBlockingTimeMs = lcpBlockingTimeMs
            self.lcpCount = lcpCount
            self.loadingTimeBlockingTimeMs = loadingTimeBlockingTimeMs
            self.loadingTimeCount = loadingTimeCount
            self.totalBlockingTimeMs = totalBlockingTimeMs
            self.totalCount = totalCount
        }
    }
}
