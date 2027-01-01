public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomaly: Hashable, Sendable, JSON.Coded {
        public var actualCost: Double
        public var anomalousCostChange: Double
        public var anomalyEnd: Int64
        public var anomalyStart: Int64
        public var dimensions: [String: String]
        public var maxCost: Double
        public var provider: String
        public var query: String
        public var uuid: String
        public var correlatedTags: [String: [String]]?
        public var dismissal: Datadog.CostAnomalyDismissal?

        public init(
            actualCost: Double,
            anomalousCostChange: Double,
            anomalyEnd: Int64,
            anomalyStart: Int64,
            dimensions: [String: String],
            maxCost: Double,
            provider: String,
            query: String,
            uuid: String,
            correlatedTags: [String: [String]]? = nil,
            dismissal: Datadog.CostAnomalyDismissal? = nil
        ) {
            self.actualCost = actualCost
            self.anomalousCostChange = anomalousCostChange
            self.anomalyEnd = anomalyEnd
            self.anomalyStart = anomalyStart
            self.dimensions = dimensions
            self.maxCost = maxCost
            self.provider = provider
            self.query = query
            self.uuid = uuid
            self.correlatedTags = correlatedTags
            self.dismissal = dismissal
        }
    }
}
