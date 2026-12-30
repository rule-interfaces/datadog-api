public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemApiPayloadMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.ItemApiPayloadMetaPage?
        public var schema: Datadog.ItemApiPayloadMetaSchema?

        public init(page: Datadog.ItemApiPayloadMetaPage? = nil, schema: Datadog.ItemApiPayloadMetaSchema? = nil) {
            self.page = page
            self.schema = schema
        }
    }
}
