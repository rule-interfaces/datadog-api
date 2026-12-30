public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3MetadataAdditionalOwnersItems: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String?

        public init(name: String, type: String? = nil) {
            self.name = name
            self.type = type
        }
    }
}
