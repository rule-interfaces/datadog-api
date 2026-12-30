import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3ServiceSpec: Hashable, Sendable, JSON.Coded {
        @Named("componentOf")
        public var componentOf: [String]?
        @Named("dependsOn")
        public var dependsOn: [String]?
        public var languages: [String]?
        public var lifecycle: String?
        public var tier: String?
        public var type: String?

        public init(componentOf: [String]? = nil, dependsOn: [String]? = nil, languages: [String]? = nil, lifecycle: String? = nil, tier: String? = nil, type: String? = nil) {
            self.componentOf = componentOf
            self.dependsOn = dependsOn
            self.languages = languages
            self.lifecycle = lifecycle
            self.tier = tier
            self.type = type
        }
    }
}
