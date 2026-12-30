public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabMetricSummary: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var key: String
        public var firstStep: Int64?
        public var lastStep: Int64?
        public var latest: Double?
        public var max: Double?
        public var mean: Double?
        public var min: Double?
        public var stddev: Double?

        public init(
            count: Int64,
            key: String,
            firstStep: Int64? = nil,
            lastStep: Int64? = nil,
            latest: Double? = nil,
            max: Double? = nil,
            mean: Double? = nil,
            min: Double? = nil,
            stddev: Double? = nil
        ) {
            self.count = count
            self.key = key
            self.firstStep = firstStep
            self.lastStep = lastStep
            self.latest = latest
            self.max = max
            self.mean = mean
            self.min = min
            self.stddev = stddev
        }
    }
}
