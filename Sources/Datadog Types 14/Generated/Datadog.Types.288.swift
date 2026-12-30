public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct StatusPagesComponentGroupRelationshipsGroup: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPagesComponentGroupRelationshipsGroupData?

        public init(data: Datadog.StatusPagesComponentGroupRelationshipsGroupData? = nil) {
            self.data = data
        }
    }
}
