public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotDataResponse: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateSnapshotDataAttributesResponse
        public var id: String
        public let type: Datadog.CreateSnapshotDataResponse.TypeValue

        public init(attributes: Datadog.CreateSnapshotDataAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .createSnapshot
        }

        private init(attributes: Datadog.CreateSnapshotDataAttributesResponse, id: String, type: Datadog.CreateSnapshotDataResponse.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CreateSnapshotDataResponse.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateSnapshotDataResponse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case createSnapshot = "create_snapshot"
    }
}
