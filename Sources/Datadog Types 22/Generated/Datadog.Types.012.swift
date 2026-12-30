public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseWatchersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CaseWatcher]

        public init(data: [Datadog.CaseWatcher]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CasesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Case]?
        public var included: [Datadog.CaseIncludedUser]?
        public var meta: Datadog.CasesResponseMeta?

        public init(data: [Datadog.Case]? = nil, included: [Datadog.CaseIncludedUser]? = nil, meta: Datadog.CasesResponseMeta? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
        }
    }
}
