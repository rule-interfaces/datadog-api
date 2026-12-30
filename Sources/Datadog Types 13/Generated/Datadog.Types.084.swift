public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var crossProductSampling: Datadog.RUMCrossProductSamplingUpdate?

        public init(crossProductSampling: Datadog.RUMCrossProductSamplingUpdate? = nil) {
            self.crossProductSampling = crossProductSampling
        }
    }
}
