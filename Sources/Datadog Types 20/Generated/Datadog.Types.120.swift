public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotDataRequest: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateSnapshotDataAttributesRequest
        public let type: Datadog.CreateSnapshotDataRequest.TypeValue

        public init(attributes: Datadog.CreateSnapshotDataAttributesRequest) {
            self.attributes = attributes
            self.type = .createSnapshot
        }

        private init(attributes: Datadog.CreateSnapshotDataAttributesRequest, type: Datadog.CreateSnapshotDataRequest.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateSnapshotDataRequest.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateSnapshotDataRequest {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createSnapshot = "create_snapshot"
    }
}
