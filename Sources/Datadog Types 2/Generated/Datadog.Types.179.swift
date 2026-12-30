public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3SystemSpec: Hashable, Sendable, JSON.Coded {
        public var components: [String]?
        public var lifecycle: String?
        public var tier: String?

        public init(components: [String]? = nil, lifecycle: String? = nil, tier: String? = nil) {
            self.components = components
            self.lifecycle = lifecycle
            self.tier = tier
        }
    }
}
