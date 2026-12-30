public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemBatchGetJourneysAttributes: Hashable, Sendable, JSON.Coded {
        public var testSuiteIds: [String]

        public init(testSuiteIds: [String]) {
            self.testSuiteIds = testSuiteIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemCreateJourneyTestSuiteAttributes: Hashable, Sendable, JSON.Coded {
        public var includeTestsFromJourneyCoverage: Bool?
        public var testSuiteName: String?

        public init(includeTestsFromJourneyCoverage: Bool? = nil, testSuiteName: String? = nil) {
            self.includeTestsFromJourneyCoverage = includeTestsFromJourneyCoverage
            self.testSuiteName = testSuiteName
        }
    }
}
