public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotebooksResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.NotebooksResponsePage?

        public init(page: Datadog.NotebooksResponsePage? = nil) {
            self.page = page
        }
    }
}
