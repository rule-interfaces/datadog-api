public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregatedLongTasksByInvokerType: Hashable, Sendable, JSON.Coded {
        public var invokerType: String
        public var statsPerView: Datadog.LongTaskStatsPerView
        public var topInvokers: [Datadog.TopLongTaskInvoker]
        public var viewOccurrences: Int32
        public var criteriaViewOccurrences: Int32?
        public var impactScore: Double?

        public init(
            invokerType: String,
            statsPerView: Datadog.LongTaskStatsPerView,
            topInvokers: [Datadog.TopLongTaskInvoker],
            viewOccurrences: Int32,
            criteriaViewOccurrences: Int32? = nil,
            impactScore: Double? = nil
        ) {
            self.invokerType = invokerType
            self.statsPerView = statsPerView
            self.topInvokers = topInvokers
            self.viewOccurrences = viewOccurrences
            self.criteriaViewOccurrences = criteriaViewOccurrences
            self.impactScore = impactScore
        }
    }
}
