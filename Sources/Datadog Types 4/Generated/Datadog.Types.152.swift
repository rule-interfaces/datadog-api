public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentationFilter: Hashable, Sendable, JSON.Coded {
        public var scope: [String]
        public var includeDeleted: Bool?
        public var isDeleted: Bool?
        public var query: String?
        public var version: Int64?

        public init(scope: [String], includeDeleted: Bool? = nil, isDeleted: Bool? = nil, query: String? = nil, version: Int64? = nil) {
            self.scope = scope
            self.includeDeleted = includeDeleted
            self.isDeleted = isDeleted
            self.query = query
            self.version = version
        }
    }
}
