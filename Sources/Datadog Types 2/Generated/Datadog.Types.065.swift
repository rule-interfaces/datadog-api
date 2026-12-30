import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        @Named("hostTags")
        public var hostTags: [String]?
        @Named("hostTagsLists")
        public var hostTagsLists: [[String]]?
        public var name: String?

        public init(description: String? = nil, enabled: Bool? = nil, hostTags: [String]? = nil, hostTagsLists: [[String]]? = nil, name: String? = nil) {
            self.description = description
            self.enabled = enabled
            self.hostTags = hostTags
            self.hostTagsLists = hostTagsLists
            self.name = name
        }
    }
}
