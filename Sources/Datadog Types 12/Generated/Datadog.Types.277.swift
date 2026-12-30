public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputSchema: Hashable, Sendable, JSON.Coded {
        public var parameters: [Datadog.InputSchemaParameters]?

        public init(parameters: [Datadog.InputSchemaParameters]? = nil) {
            self.parameters = parameters
        }
    }
}
