public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemCreateJourneyTestSuiteData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.DemCreateJourneyTestSuiteData.TypeValue
        public var attributes: Datadog.DemCreateJourneyTestSuiteAttributes?

        public init(attributes: Datadog.DemCreateJourneyTestSuiteAttributes? = nil) {
            self.attributes = attributes
            self.type = .createTestSuiteForJourneyRequest
        }

        private init(type: Datadog.DemCreateJourneyTestSuiteData.TypeValue, attributes: Datadog.DemCreateJourneyTestSuiteAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.DemCreateJourneyTestSuiteData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemCreateJourneyTestSuiteData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createTestSuiteForJourneyRequest = "create_test_suite_for_journey_request"
    }
}
