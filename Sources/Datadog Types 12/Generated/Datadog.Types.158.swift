public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadMetaSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [Datadog.ItemApiPayloadMetaSchemaField]?
        public var primaryKey: String?

        public init(fields: [Datadog.ItemApiPayloadMetaSchemaField]? = nil, primaryKey: String? = nil) {
            self.fields = fields
            self.primaryKey = primaryKey
        }
    }
}
