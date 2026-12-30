public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CaseTypeResource]?

        public init(data: [Datadog.CaseTypeResource]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypeResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CaseTypeResource?

        public init(data: Datadog.CaseTypeResource? = nil) {
            self.data = data
        }
    }
}
