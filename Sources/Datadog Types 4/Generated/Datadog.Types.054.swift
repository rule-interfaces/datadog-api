public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsInferenceErrorResponse: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var type: String

        public init(message: String, type: String) {
            self.message = message
            self.type = type
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteProjectsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var projectIds: [String]

        public init(projectIds: [String]) {
            self.projectIds = projectIds
        }
    }
}
