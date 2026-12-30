public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMTimeseriesAttributes: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMTimeseriesColumns
        public var name: String
        public var schema: String

        public init(data: Datadog.RUMTimeseriesColumns, name: String, schema: String) {
            self.data = data
            self.name = name
            self.schema = schema
        }
    }
}
