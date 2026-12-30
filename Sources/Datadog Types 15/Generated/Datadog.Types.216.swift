public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2DataAttributesSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.TableResultV2DataAttributesSchemaFieldsItems]
        public var primaryKeys: [String]

        public init(fields: [Datadog.TableResultV2DataAttributesSchemaFieldsItems], primaryKeys: [String]) {
            self.fields = fields
            self.primaryKeys = primaryKeys
        }
    }
}
