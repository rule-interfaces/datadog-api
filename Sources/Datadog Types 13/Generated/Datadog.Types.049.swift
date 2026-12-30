public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsPageMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.RecommendationsPageMetaPage?
        public var view: String?
        public var window: Datadog.CostRecommendationWindow?

        public init(page: Datadog.RecommendationsPageMetaPage? = nil, view: String? = nil, window: Datadog.CostRecommendationWindow? = nil) {
            self.page = page
            self.view = view
            self.window = window
        }
    }
}
