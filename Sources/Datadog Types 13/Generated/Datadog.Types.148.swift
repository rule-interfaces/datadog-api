public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.PatchTableRequestDataAttributesSchemaFieldsItems]
        public var primaryKeys: [String]

        public init(fields: [Datadog.PatchTableRequestDataAttributesSchemaFieldsItems], primaryKeys: [String]) {
            self.fields = fields
            self.primaryKeys = primaryKeys
        }
    }
}
