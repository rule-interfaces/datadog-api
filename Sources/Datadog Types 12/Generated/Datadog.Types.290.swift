public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueImpactAccount: Hashable, Sendable, JSON.Coded {
        public var errorCounts: Datadog.IssueImpactErrorCounts
        public var id: String
        public var significant: Bool
        public var name: String?

        public init(errorCounts: Datadog.IssueImpactErrorCounts, id: String, significant: Bool, name: String? = nil) {
            self.errorCounts = errorCounts
            self.id = id
            self.significant = significant
            self.name = name
        }
    }
}
