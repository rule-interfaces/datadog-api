public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct ExperimentsCreateExperimentV2RequestDataAttributesTrafficExposureStepsItems: Hashable, Sendable, JSON.Coded {
        public var fraction: Double
        public var durationMs: Int64?

        public init(fraction: Double, durationMs: Int64? = nil) {
            self.fraction = fraction
            self.durationMs = durationMs
        }
    }
}
