public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityContextResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.EntityContextPage
        public var totalCount: Int32

        public init(page: Datadog.EntityContextPage, totalCount: Int32) {
            self.page = page
            self.totalCount = totalCount
        }
    }
}
