public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnapshotCreateRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SnapshotCreateRequestData.TypeValue
        public var attributes: Datadog.SnapshotCreateRequestDataAttributes?

        public init(attributes: Datadog.SnapshotCreateRequestDataAttributes? = nil) {
            self.attributes = attributes
            self.type = .snapshots
        }

        private init(type: Datadog.SnapshotCreateRequestData.TypeValue, attributes: Datadog.SnapshotCreateRequestDataAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SnapshotCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SnapshotCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case snapshots
    }
}
