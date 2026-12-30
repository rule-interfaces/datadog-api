public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Datadog.ValidationError]?

        public init(errors: [Datadog.ValidationError]? = nil) {
            self.errors = errors
        }
    }
}
