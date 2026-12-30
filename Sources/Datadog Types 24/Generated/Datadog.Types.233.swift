public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedSchemaAttributes: Hashable, Sendable, JSON.Coded {
        public var schema: Datadog.EntityV3?

        public init(schema: Datadog.EntityV3? = nil) {
            self.schema = schema
        }
    }
}
