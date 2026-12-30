public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SnapshotData.TypeValue
        public var attributes: Datadog.SnapshotDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SnapshotDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .snapshots
        }

        private init(type: Datadog.SnapshotData.TypeValue, attributes: Datadog.SnapshotDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SnapshotData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnapshotData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snapshots
    }
}
