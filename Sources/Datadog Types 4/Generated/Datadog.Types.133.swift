public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentAIPostmortemDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var actionItems: String?
        public var customerImpact: String?
        public var executiveSummary: String?
        public var keyTimeline: String?
        public var lessonsLearned: String?
        public var systemOverview: String?

        public init(
            actionItems: String? = nil,
            customerImpact: String? = nil,
            executiveSummary: String? = nil,
            keyTimeline: String? = nil,
            lessonsLearned: String? = nil,
            systemOverview: String? = nil
        ) {
            self.actionItems = actionItems
            self.customerImpact = customerImpact
            self.executiveSummary = executiveSummary
            self.keyTimeline = keyTimeline
            self.lessonsLearned = lessonsLearned
            self.systemOverview = systemOverview
        }
    }
}
