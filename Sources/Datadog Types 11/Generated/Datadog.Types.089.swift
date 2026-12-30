public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalOrgsMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.GlobalOrgsMetaPage?

        public init(page: Datadog.GlobalOrgsMetaPage? = nil) {
            self.page = page
        }
    }
}
