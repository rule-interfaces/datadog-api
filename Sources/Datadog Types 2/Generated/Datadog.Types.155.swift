public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionRequestDataAttributesFieldsItems: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var sourceName: String
        public var type: String
        public var description: String?
        public var displayName: String?
        public var groups: [String]?

        public init(id: String, sourceName: String, type: String, description: String? = nil, displayName: String? = nil, groups: [String]? = nil) {
            self.id = id
            self.sourceName = sourceName
            self.type = type
            self.description = description
            self.displayName = displayName
            self.groups = groups
        }
    }
}
