public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Environment

        public init(data: Datadog.Environment) {
            self.data = data
        }
    }
}
