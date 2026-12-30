public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetInvestigationResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var conclusions: [Datadog.InvestigationConclusion]
        public var status: String
        public var title: String

        public init(conclusions: [Datadog.InvestigationConclusion], status: String, title: String) {
            self.conclusions = conclusions
            self.status = status
            self.title = title
        }
    }
}
