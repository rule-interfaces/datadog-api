public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateActionConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ActionConnectionData?

        public init(data: Datadog.ActionConnectionData? = nil) {
            self.data = data
        }
    }
}
