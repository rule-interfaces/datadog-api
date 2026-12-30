public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsBanditTrafficSummaryV2DTO: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsBanditTrafficSummaryV2DTOData

        public init(data: Datadog.ExperimentsBanditTrafficSummaryV2DTOData) {
            self.data = data
        }
    }
}
