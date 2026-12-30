public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemRecommendedTestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemRecommendedTestAttributes
        public var id: String
        public let type: Datadog.DemRecommendedTestData.TypeValue

        public init(attributes: Datadog.DemRecommendedTestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .recommendedTests
        }

        private init(attributes: Datadog.DemRecommendedTestAttributes, id: String, type: Datadog.DemRecommendedTestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemRecommendedTestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemRecommendedTestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendedTests = "recommended_tests"
    }
}
