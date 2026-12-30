public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseInsightsAttributes: Hashable, Sendable, JSON.Coded {
        public var insights: [Datadog.CaseInsight]

        public init(insights: [Datadog.CaseInsight]) {
            self.insights = insights
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CasesResponseMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.CasesResponseMetaPagination?

        public init(page: Datadog.CasesResponseMetaPagination? = nil) {
            self.page = page
        }
    }
}
