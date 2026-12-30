public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetRecordsDataAttributesRequest
        public let type: Datadog.LLMObsDatasetRecordsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetRecordsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetRecordsDataAttributesRequest, type: Datadog.LLMObsDatasetRecordsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetRecordsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetRecordsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
