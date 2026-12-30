import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3APISpec: Hashable, Sendable, JSON.Coded {
        @Named("implementedBy")
        public var implementedBy: [String]?
        public var interface: Datadog.EntityV3APISpecInterface?
        public var lifecycle: String?
        public var tier: String?
        public var type: String?

        public init(implementedBy: [String]? = nil, interface: Datadog.EntityV3APISpecInterface? = nil, lifecycle: String? = nil, tier: String? = nil, type: String? = nil) {
            self.implementedBy = implementedBy
            self.interface = interface
            self.lifecycle = lifecycle
            self.tier = tier
            self.type = type
        }
    }
}
