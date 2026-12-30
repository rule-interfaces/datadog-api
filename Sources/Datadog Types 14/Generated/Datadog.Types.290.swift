public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPagesComponentGroupRelationshipsStatusPage: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.StatusPagesComponentGroupRelationshipsStatusPageData

        public init(data: Datadog.StatusPagesComponentGroupRelationshipsStatusPageData) {
            self.data = data
        }
    }
}
