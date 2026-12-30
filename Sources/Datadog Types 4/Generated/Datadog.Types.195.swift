public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvestigationConclusion: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var summary: String
        public var title: String

        public init(description: String, summary: String, title: String) {
            self.description = description
            self.summary = summary
            self.title = title
        }
    }
}
