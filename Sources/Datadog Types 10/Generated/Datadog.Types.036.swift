public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemBatchGetJourneysData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DemBatchGetJourneysAttributes
        public let type: Datadog.DemBatchGetJourneysData.TypeValue

        public init(attributes: Datadog.DemBatchGetJourneysAttributes) {
            self.attributes = attributes
            self.type = .batchGetJourneysByTestSuiteIdsRequest
        }

        private init(attributes: Datadog.DemBatchGetJourneysAttributes, type: Datadog.DemBatchGetJourneysData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DemBatchGetJourneysData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DemBatchGetJourneysData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchGetJourneysByTestSuiteIdsRequest = "batch_get_journeys_by_test_suite_ids_request"
    }
}
