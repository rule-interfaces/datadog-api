public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsSpanToolDefinition: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?
        public var schema: JSON?
        public var version: String?

        public init(description: String? = nil, name: String? = nil, schema: JSON? = nil, version: String? = nil) {
            self.description = description
            self.name = name
            self.schema = schema
            self.version = version
        }
    }
}
