public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunUpdateDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgAuthorizedClientUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}
