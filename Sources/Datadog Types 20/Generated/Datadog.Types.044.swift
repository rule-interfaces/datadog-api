public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsHoldoutAnalysisPlanV2Response: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ExperimentsHoldoutAnalysisPlanV2Data

        public init(data: Datadog.ExperimentsHoldoutAnalysisPlanV2Data) {
            self.data = data
        }
    }
}
