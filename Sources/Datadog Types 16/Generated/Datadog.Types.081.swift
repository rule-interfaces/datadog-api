public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssigneeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AssigneeResponseData
        public var meta: Datadog.AssigneeResponseMeta?

        public init(data: Datadog.AssigneeResponseData, meta: Datadog.AssigneeResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
