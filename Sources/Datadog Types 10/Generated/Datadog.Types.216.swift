public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseDataRelationshipsOncalls: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.EntityResponseDataRelationshipsOncallsDataItems]?

        public init(data: [Datadog.EntityResponseDataRelationshipsOncallsDataItems]? = nil) {
            self.data = data
        }
    }
}
