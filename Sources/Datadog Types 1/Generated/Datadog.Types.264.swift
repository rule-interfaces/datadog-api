public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRequestRuleArgument: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var name: String?

        public init(description: String? = nil, name: String? = nil) {
            self.description = description
            self.name = name
        }
    }
}
