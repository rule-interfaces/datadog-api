public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StepDisplay: Hashable, Sendable, JSON.Coded {
        public var bounds: Datadog.StepDisplayBounds?

        public init(bounds: Datadog.StepDisplayBounds? = nil) {
            self.bounds = bounds
        }
    }
}
