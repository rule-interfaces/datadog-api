public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteDatasetRecordsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteDatasetRecordsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteDatasetRecordsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteDatasetRecordsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDeleteDatasetRecordsDataAttributesRequest, type: Datadog.LLMObsDeleteDatasetRecordsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteDatasetRecordsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteDatasetRecordsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
