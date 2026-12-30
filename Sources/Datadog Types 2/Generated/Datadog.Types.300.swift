import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3DatadogCodeLocationItem: Hashable, Sendable, JSON.Coded {
        public var paths: [String]?
        @Named("repositoryURL")
        public var repositoryUrl: String?

        public init(paths: [String]? = nil, repositoryUrl: String? = nil) {
            self.paths = paths
            self.repositoryUrl = repositoryUrl
        }
    }
}
