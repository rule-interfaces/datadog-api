public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeySourceAttributes: Hashable, Sendable, JSON.Coded {
        public var tagKey: String
        public var tagSources: [String]

        public init(tagKey: String, tagSources: [String]) {
            self.tagKey = tagKey
            self.tagSources = tagSources
        }
    }
}
