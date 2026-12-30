public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetTracersResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var tracers: [Datadog.FleetTracerAttributes]?

        public init(tracers: [Datadog.FleetTracerAttributes]? = nil) {
            self.tracers = tracers
        }
    }
}
