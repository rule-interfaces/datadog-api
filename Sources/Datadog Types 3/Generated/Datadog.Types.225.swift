public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMappingResponseDataAttributesAttributesItems: Hashable, Sendable, JSON.Coded {
        public var attribute: String?
        public var description: String?
        public var displayName: String?
        public var groups: [String]?
        public var isCustom: Bool?
        public var type: String?

        public init(attribute: String? = nil, description: String? = nil, displayName: String? = nil, groups: [String]? = nil, isCustom: Bool? = nil, type: String? = nil) {
            self.attribute = attribute
            self.description = description
            self.displayName = displayName
            self.groups = groups
            self.isCustom = isCustom
            self.type = type
        }
    }
}
