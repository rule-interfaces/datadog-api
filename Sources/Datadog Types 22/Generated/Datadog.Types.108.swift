public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOCorrectionResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SLOCorrection?

        public init(data: Datadog.SLOCorrection? = nil) {
            self.data = data
        }
    }
}
