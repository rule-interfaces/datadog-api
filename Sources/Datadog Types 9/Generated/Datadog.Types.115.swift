public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchUpsertRowsRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var values: [String: Datadog.BatchUpsertRowsRequestDataAttributesValue]

        public init(values: [String: Datadog.BatchUpsertRowsRequestDataAttributesValue]) {
            self.values = values
        }
    }
}
