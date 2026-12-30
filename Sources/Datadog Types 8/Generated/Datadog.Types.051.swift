public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationSecretsConfigDecryption: Hashable, Sendable, JSON.Coded {
        public var key: String?

        public init(key: String? = nil) {
            self.key = key
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsPrivateLocationCreationResponseResultEncryption: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var key: String?

        public init(id: String? = nil, key: String? = nil) {
            self.id = id
            self.key = key
        }
    }
}
