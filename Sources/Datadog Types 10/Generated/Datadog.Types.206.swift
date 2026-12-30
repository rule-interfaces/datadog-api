public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct CreateComponentRequestDataRelationshipsGroup: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateComponentRequestDataRelationshipsGroupData?

        public init(data: Datadog.CreateComponentRequestDataRelationshipsGroupData? = nil) {
            self.data = data
        }
    }
}
