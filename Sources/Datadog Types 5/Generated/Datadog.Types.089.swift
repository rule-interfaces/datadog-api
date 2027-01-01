public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ModelLabFacetKeysAttributes: Hashable, Sendable, JSON.Coded {
        public var parameters: [String]
        public var tags: [String]
        public var metrics: [String]?

        public init(parameters: [String], tags: [String], metrics: [String]? = nil) {
            self.parameters = parameters
            self.tags = tags
            self.metrics = metrics
        }
    }
}
