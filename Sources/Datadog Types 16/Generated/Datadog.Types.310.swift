public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneySignal: Hashable, Sendable, JSON.Coded {
        public var detail: Datadog.DemJourneySignalDetail?
        public var signalRef: String?
        public var signalType: String?
        public var status: String?
        @Rest
        public var additional: [String: JSON]

        public init(detail: Datadog.DemJourneySignalDetail? = nil, signalRef: String? = nil, signalType: String? = nil, status: String? = nil, additional: [String: JSON] = [:]) {
            self.detail = detail
            self.signalRef = signalRef
            self.signalType = signalType
            self.status = status
            self.additional = additional
        }
    }
}
