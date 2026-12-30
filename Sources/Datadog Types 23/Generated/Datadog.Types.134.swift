public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterVersionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityFilterVersion]

        public init(data: [Datadog.SecurityFilterVersion]) {
            self.data = data
        }
    }
}
