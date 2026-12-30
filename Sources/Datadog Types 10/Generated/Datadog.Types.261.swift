public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateDataRelationshipsDegradation: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DegradationUpdateDataRelationshipsDegradationData

        public init(data: Datadog.DegradationUpdateDataRelationshipsDegradationData) {
            self.data = data
        }
    }
}
