public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdate: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationUpdateData?
        public var included: [Datadog.DegradationUpdateIncluded]?

        public init(data: Datadog.DegradationUpdateData? = nil, included: [Datadog.DegradationUpdateIncluded]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
