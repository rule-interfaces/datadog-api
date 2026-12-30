public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyTestSuiteResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemJourneyTestSuiteResponseAttributes
        public var id: String
        public let type: Datadog.DemJourneyTestSuiteResponseData.TypeValue

        public init(attributes: Datadog.DemJourneyTestSuiteResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .journeyTestSuite
        }

        private init(attributes: Datadog.DemJourneyTestSuiteResponseAttributes, id: String, type: Datadog.DemJourneyTestSuiteResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DemJourneyTestSuiteResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemJourneyTestSuiteResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyTestSuite = "journey_test_suite"
    }
}
