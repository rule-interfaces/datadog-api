public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SnapshotData?

        public init(data: Datadog.SnapshotData? = nil) {
            self.data = data
        }
    }
}
