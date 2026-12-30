public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDatasetRestoreVersionDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDatasetRestoreVersionDataAttributesRequest
        public var id: String
        public let type: Datadog.LLMObsDatasetRestoreVersionDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDatasetRestoreVersionDataAttributesRequest, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasets
        }

        private init(attributes: Datadog.LLMObsDatasetRestoreVersionDataAttributesRequest, id: String, type: Datadog.LLMObsDatasetRestoreVersionDataRequest.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDatasetRestoreVersionDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDatasetRestoreVersionDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasets
    }
}
