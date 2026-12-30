public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesAggregateResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMTimeseriesAggregateAttributes
        public var id: String
        public let type: Datadog.RUMTimeseriesAggregateResource.TypeValue

        public init(attributes: Datadog.RUMTimeseriesAggregateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .timeseriesAggregate
        }

        private init(attributes: Datadog.RUMTimeseriesAggregateAttributes, id: String, type: Datadog.RUMTimeseriesAggregateResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMTimeseriesAggregateResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMTimeseriesAggregateResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timeseriesAggregate = "timeseries_aggregate"
    }
}
