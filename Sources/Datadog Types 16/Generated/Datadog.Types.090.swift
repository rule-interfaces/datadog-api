public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedSuitesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeletedSuiteResponseData]?

        public init(data: [Datadog.DeletedSuiteResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedTestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeletedTestResponseData]?

        public init(data: [Datadog.DeletedTestResponseData]? = nil) {
            self.data = data
        }
    }
}
