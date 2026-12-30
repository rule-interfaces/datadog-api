public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct StatusPagesComponentDataRelationshipsGroup: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPagesComponentDataRelationshipsGroupData?

        public init(data: Datadog.StatusPagesComponentDataRelationshipsGroupData? = nil) {
            self.data = data
        }
    }
}
