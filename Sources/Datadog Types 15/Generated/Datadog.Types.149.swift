public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOpenAPIResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var failedEndpoints: [Datadog.OpenAPIEndpoint]?

        public init(failedEndpoints: [Datadog.OpenAPIEndpoint]? = nil) {
            self.failedEndpoints = failedEndpoints
        }
    }
}
