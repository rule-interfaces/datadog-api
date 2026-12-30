public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteAnnotationsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .annotations
        }

        private init(attributes: Datadog.LLMObsDeleteAnnotationsDataAttributesRequest, type: Datadog.LLMObsDeleteAnnotationsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteAnnotationsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteAnnotationsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotations
    }
}
