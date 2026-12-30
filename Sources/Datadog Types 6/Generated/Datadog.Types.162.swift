public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlaylistDataAttributesCreatedBy: Hashable, Sendable, JSON.Coded {
        public var handle: String
        public var id: String
        public var uuid: String
        public var icon: String?
        public var name: String?

        public init(handle: String, id: String, uuid: String, icon: String? = nil, name: String? = nil) {
            self.handle = handle
            self.id = id
            self.uuid = uuid
            self.icon = icon
            self.name = name
        }
    }
}
