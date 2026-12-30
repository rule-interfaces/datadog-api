public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRecordsUpdateDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetRecordsUpdateDataAttributesRequest
        public let type: Datadog.LLMObsDatasetRecordsUpdateDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetRecordsUpdateDataAttributesRequest) {
            self.attributes = attributes
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetRecordsUpdateDataAttributesRequest, type: Datadog.LLMObsDatasetRecordsUpdateDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetRecordsUpdateDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetRecordsUpdateDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
