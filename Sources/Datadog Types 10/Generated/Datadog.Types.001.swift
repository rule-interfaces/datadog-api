public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAppsDatastoreItemResponseArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DeleteAppsDatastoreItemResponseData]

        public init(data: [Datadog.DeleteAppsDatastoreItemResponseData]) {
            self.data = data
        }
    }
}
