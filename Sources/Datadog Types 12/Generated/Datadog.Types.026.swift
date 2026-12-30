public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteProjectsDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.LLMObsDeleteProjectsDataAttributesRequest
        public let type: Datadog.LLMObsDeleteProjectsDataRequest.TypeValue

        public init(attributes: Datadog.LLMObsDeleteProjectsDataAttributesRequest) {
            self.attributes = attributes
            self.type = .projects
        }

        private init(attributes: Datadog.LLMObsDeleteProjectsDataAttributesRequest, type: Datadog.LLMObsDeleteProjectsDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.LLMObsDeleteProjectsDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDeleteProjectsDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projects
    }
}
