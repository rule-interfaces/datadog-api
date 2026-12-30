public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricSeries: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var points: [Datadog.MetricPoint]
        public var interval: Int64?
        public var metadata: Datadog.MetricMetadata?
        public var resources: [Datadog.MetricResource]?
        public var sourceTypeName: String?
        public var tags: [String]?
        public var type: Int32?
        public var unit: String?

        public init(
            metric: String,
            points: [Datadog.MetricPoint],
            interval: Int64? = nil,
            metadata: Datadog.MetricMetadata? = nil,
            resources: [Datadog.MetricResource]? = nil,
            sourceTypeName: String? = nil,
            tags: [String]? = nil,
            type: Int32? = nil,
            unit: String? = nil
        ) {
            self.metric = metric
            self.points = points
            self.interval = interval
            self.metadata = metadata
            self.resources = resources
            self.sourceTypeName = sourceTypeName
            self.tags = tags
            self.type = type
            self.unit = unit
        }
    }
}
