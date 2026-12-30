public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableRowResourceArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.TableRowResourceData]
        public var meta: Datadog.TableRowResourceArrayMeta?

        public init(data: [Datadog.TableRowResourceData], meta: Datadog.TableRowResourceArrayMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotArray: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SnapshotData]

        public init(data: [Datadog.SnapshotData]) {
            self.data = data
        }
    }
}
