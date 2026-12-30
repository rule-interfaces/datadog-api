public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleMappingTransform: Hashable, Sendable, JSON.Coded {
        public var mapping: JSON
        public var syntheticTag: String

        public init(mapping: JSON, syntheticTag: String) {
            self.mapping = mapping
            self.syntheticTag = syntheticTag
        }
    }
}
