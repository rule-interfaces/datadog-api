public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryMetricsSeriesMetadataUnit: Hashable, Sendable, JSON.Coded {
        public var family: String?
        public var id: Int64?
        public var name: String?
        public var plural: String?
        public var scaleFactor: Double?
        public var shortName: String?

        public init(family: String? = nil, id: Int64? = nil, name: String? = nil, plural: String? = nil, scaleFactor: Double? = nil, shortName: String? = nil) {
            self.family = family
            self.id = id
            self.name = name
            self.plural = plural
            self.scaleFactor = scaleFactor
            self.shortName = shortName
        }
    }
}
