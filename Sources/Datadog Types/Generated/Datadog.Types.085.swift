public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebooksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.NotebooksResponseData]?
        public var meta: Datadog.NotebooksResponseMeta?

        public init(data: [Datadog.NotebooksResponseData]? = nil, meta: Datadog.NotebooksResponseMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
