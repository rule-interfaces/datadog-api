public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SnapshotUpdateRequestData.TypeValue
        public var attributes: Datadog.SnapshotUpdateRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SnapshotUpdateRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .snapshots
        }

        private init(type: Datadog.SnapshotUpdateRequestData.TypeValue, attributes: Datadog.SnapshotUpdateRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SnapshotUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnapshotUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snapshots
    }
}
