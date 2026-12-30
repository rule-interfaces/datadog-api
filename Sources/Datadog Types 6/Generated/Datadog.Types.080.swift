public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchMaintenanceUpdateRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchComponentRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var position: Int64?

        public init(name: String? = nil, position: Int64? = nil) {
            self.name = name
            self.position = position
        }
    }
}
