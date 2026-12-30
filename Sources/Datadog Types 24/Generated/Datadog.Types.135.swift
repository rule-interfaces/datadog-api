public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Degradation: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationData?
        public var included: [Datadog.DegradationIncluded]?

        public init(data: Datadog.DegradationData? = nil, included: [Datadog.DegradationIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
