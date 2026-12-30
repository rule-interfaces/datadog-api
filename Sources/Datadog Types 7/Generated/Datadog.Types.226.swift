public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationKeyEvidence: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var finding: String
        public var sourceSteps: [String]?

        public init(category: String, finding: String, sourceSteps: [String]? = nil) {
            self.category = category
            self.finding = finding
            self.sourceSteps = sourceSteps
        }
    }
}
