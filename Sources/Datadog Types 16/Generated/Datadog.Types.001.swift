public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatastoreArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DatastoreData]

        public init(data: [Datadog.DatastoreData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Datastore: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatastoreData?

        public init(data: Datadog.DatastoreData? = nil) {
            self.data = data
        }
    }
}
