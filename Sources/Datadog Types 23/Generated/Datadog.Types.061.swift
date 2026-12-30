public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsAnnotationsDataAttributesRequest
        public let type: Datadog.LLMObsAnnotationsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsAnnotationsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .annotations
        }

        private init(attributes: Datadog.LLMObsAnnotationsDataAttributesRequest, type: Datadog.LLMObsAnnotationsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsAnnotationsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsAnnotationsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case annotations
    }
}
