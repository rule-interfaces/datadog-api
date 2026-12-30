public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemRecommendedTestsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DemRecommendedTestData]

        public init(data: [Datadog.DemRecommendedTestData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyTestSuiteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DemJourneyTestSuiteResponseData

        public init(data: Datadog.DemJourneyTestSuiteResponseData) {
            self.data = data
        }
    }
}
