public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyBurnRateSnapshot: Hashable, Sendable, JSON.Coded {
        public var errorBudgetConsumed: Double?
        public var indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var timeframe: String?
        public var value: Double?
        @Rest
        public var additional: [String: JSON]

        public init(
            errorBudgetConsumed: Double? = nil,
            indexedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            timeframe: String? = nil,
            value: Double? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.errorBudgetConsumed = errorBudgetConsumed
            self.indexedAt = indexedAt
            self.timeframe = timeframe
            self.value = value
            self.additional = additional
        }
    }
}
