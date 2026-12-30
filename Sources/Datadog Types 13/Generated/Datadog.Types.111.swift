public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.PaginationMetaPage?

        public init(page: Datadog.PaginationMetaPage? = nil) {
            self.page = page
        }
    }
}
