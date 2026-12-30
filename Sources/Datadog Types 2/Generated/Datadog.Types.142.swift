public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTenancyConfigDataAttributesAuthCredentials: Hashable, Sendable, JSON.Coded {
        public var privateKey: String
        public var fingerprint: String?

        public init(privateKey: String, fingerprint: String? = nil) {
            self.privateKey = privateKey
            self.fingerprint = fingerprint
        }
    }
}
