public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsAggregateResponseMeta: Hashable, Sendable, JSON.Coded {
        public var approximate: Bool
        public var missingComputes: [String]
        public var recentlyChanged: Int64
        public var view: String
        public var window: Datadog.CostRecommendationWindow

        public init(approximate: Bool, missingComputes: [String], recentlyChanged: Int64, view: String, window: Datadog.CostRecommendationWindow) {
            self.approximate = approximate
            self.missingComputes = missingComputes
            self.recentlyChanged = recentlyChanged
            self.view = view
            self.window = window
        }
    }
}
