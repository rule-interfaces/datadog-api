public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLongTaskInvoker: Hashable, Sendable, JSON.Coded {
        public var invoker: String
        public var statsPerView: Datadog.LongTaskStatsPerView
        public var viewOccurrences: Int32
        public var criteriaViewOccurrences: Int32?
        public var file: String?
        public var impactScore: Double?

        public init(invoker: String, statsPerView: Datadog.LongTaskStatsPerView, viewOccurrences: Int32, criteriaViewOccurrences: Int32? = nil, file: String? = nil, impactScore: Double? = nil) {
            self.invoker = invoker
            self.statsPerView = statsPerView
            self.viewOccurrences = viewOccurrences
            self.criteriaViewOccurrences = criteriaViewOccurrences
            self.file = file
            self.impactScore = impactScore
        }
    }
}
