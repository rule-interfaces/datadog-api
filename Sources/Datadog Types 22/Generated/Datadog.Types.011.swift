public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseView

        public init(data: Datadog.CaseView) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Case?
        public var included: [Datadog.CaseIncludedUser]?

        @inline(never)
        public init(data: Datadog.Case? = nil, included: [Datadog.CaseIncludedUser]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
