public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseLinksResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CaseLink]

        public init(data: [Datadog.CaseLink]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseLinkResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseLink

        public init(data: Datadog.CaseLink) {
            self.data = data
        }
    }
}
