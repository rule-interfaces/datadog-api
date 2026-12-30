public import Coder
public import Datadog_Types_1
public import Datadog_Types_16
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneyState: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var lastChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var signals: [Datadog.DemJourneySignal]?
        @Rest
        public var additional: [String: JSON]

        public init(kind: String? = nil, lastChangedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, signals: [Datadog.DemJourneySignal]? = nil, additional: [String: JSON] = [:]) {
            self.kind = kind
            self.lastChangedAt = lastChangedAt
            self.signals = signals
            self.additional = additional
        }
    }
}
