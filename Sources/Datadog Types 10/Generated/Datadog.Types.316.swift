public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneySignalDetail: Hashable, Sendable, JSON.Coded {
        public var burnRate: Datadog.DemJourneyBurnRateSnapshot?
        @Rest
        public var additional: [String: JSON]

        public init(burnRate: Datadog.DemJourneyBurnRateSnapshot? = nil, additional: [String: JSON] = [:]) {
            self.burnRate = burnRate
            self.additional = additional
        }
    }
}
