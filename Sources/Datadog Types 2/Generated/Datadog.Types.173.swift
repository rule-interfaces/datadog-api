public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityResponseIncludedRelatedEntityAttributes: Hashable, Sendable, JSON.Coded {
        public var kind: String?
        public var name: String?
        public var namespace: String?
        public var type: String?

        public init(kind: String? = nil, name: String? = nil, namespace: String? = nil, type: String? = nil) {
            self.kind = kind
            self.name = name
            self.namespace = namespace
            self.type = type
        }
    }
}
