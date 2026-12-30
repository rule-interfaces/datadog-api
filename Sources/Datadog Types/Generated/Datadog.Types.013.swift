public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemSearchInferredJourneysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DemInferredJourneyItem]

        public init(data: [Datadog.DemInferredJourneyItem]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DemJourneysListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DemJourneyResponseData]

        public init(data: [Datadog.DemJourneyResponseData]) {
            self.data = data
        }
    }
}
