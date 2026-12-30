public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsVertexAIMetadata: Hashable, Sendable, JSON.Coded {
        public var location: String?
        public var project: String?
        public var projectIds: [String]?

        public init(location: String? = nil, project: String? = nil, projectIds: [String]? = nil) {
            self.location = location
            self.project = project
            self.projectIds = projectIds
        }
    }
}
