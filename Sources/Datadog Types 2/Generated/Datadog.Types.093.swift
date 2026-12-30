public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationSchemaAttributes: Hashable, Sendable, JSON.Coded {
        public var schema: JSON
        public var sourceTypeId: Int32?

        public init(schema: JSON, sourceTypeId: Int32? = nil) {
            self.schema = schema
            self.sourceTypeId = sourceTypeId
        }
    }
}
