public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var meta: Datadog.ServiceDefinitionMeta?
        public var schema: Datadog.ServiceDefinitionSchema?

        public init(meta: Datadog.ServiceDefinitionMeta? = nil, schema: Datadog.ServiceDefinitionSchema? = nil) {
            self.meta = meta
            self.schema = schema
        }
    }
}
