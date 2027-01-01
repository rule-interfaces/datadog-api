public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.CreateTableRequestDataAttributesSchemaFieldsItems]
        public var primaryKeys: [String]

        public init(fields: [Datadog.CreateTableRequestDataAttributesSchemaFieldsItems], primaryKeys: [String]) {
            self.fields = fields
            self.primaryKeys = primaryKeys
        }
    }
}
