import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeRelationshipsCreatedByData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DowntimeRelationshipsCreatedByData.TypeValue.users)
        public let type: Datadog.DowntimeRelationshipsCreatedByData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .users
        }

        private init(type: Datadog.DowntimeRelationshipsCreatedByData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.DowntimeRelationshipsCreatedByData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeRelationshipsCreatedByData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}
