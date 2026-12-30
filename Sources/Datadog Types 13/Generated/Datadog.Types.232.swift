public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputSchema: Hashable, Sendable, JSON.Coded {
        public var parameters: [Datadog.OutputSchemaParameters]?

        public init(parameters: [Datadog.OutputSchemaParameters]? = nil) {
            self.parameters = parameters
        }
    }
}
