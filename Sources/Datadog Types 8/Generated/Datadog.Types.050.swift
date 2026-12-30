public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsLocation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationSecretsAuthentication: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var key: String?

        public init(id: String? = nil, key: String? = nil) {
            self.id = id
            self.key = key
        }
    }
}
