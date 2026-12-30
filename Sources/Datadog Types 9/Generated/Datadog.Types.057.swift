public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct V1MetricMetadata: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var integration: String?
        public var perUnit: String?
        public var shortName: String?
        public var statsdInterval: Int64?
        public var type: String?
        public var unit: String?

        public init(description: String? = nil, integration: String? = nil, perUnit: String? = nil, shortName: String? = nil, statsdInterval: Int64? = nil, type: String? = nil, unit: String? = nil) {
            self.description = description
            self.integration = integration
            self.perUnit = perUnit
            self.shortName = shortName
            self.statsdInterval = statsdInterval
            self.type = type
            self.unit = unit
        }
    }
}
