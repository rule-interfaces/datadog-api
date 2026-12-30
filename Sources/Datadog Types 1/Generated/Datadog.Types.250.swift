public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterRulesTargetTags: Hashable, Sendable, JSON.Coded {
        public var category: String?
        public var type: String?
        @Rest
        public var additional: [String: String]

        public init(category: String? = nil, type: String? = nil, additional: [String: String] = [:]) {
            self.category = category
            self.type = type
            self.additional = additional
        }
    }
}
