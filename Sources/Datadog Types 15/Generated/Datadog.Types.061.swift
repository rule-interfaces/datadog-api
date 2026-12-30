public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorklflowCancelInstanceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WorklflowCancelInstanceResponseData?

        public init(data: Datadog.WorklflowCancelInstanceResponseData? = nil) {
            self.data = data
        }
    }
}
