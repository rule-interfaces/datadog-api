public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPServiceAccount: Hashable, Sendable, JSON.Coded {
        public var privateKey: Datadog.GCPServiceAccountPrivateKey
        public var serviceAccountEmail: Datadog.GCPServiceAccountServiceAccountEmail
        public let type: Datadog.GCPServiceAccount.TypeValue

        public init(privateKey: Datadog.GCPServiceAccountPrivateKey, serviceAccountEmail: Datadog.GCPServiceAccountServiceAccountEmail) {
            self.privateKey = privateKey
            self.serviceAccountEmail = serviceAccountEmail
            self.type = .gcpServiceAccount
        }

        private init(privateKey: Datadog.GCPServiceAccountPrivateKey, serviceAccountEmail: Datadog.GCPServiceAccountServiceAccountEmail, type: Datadog.GCPServiceAccount.TypeValue) {
            self.privateKey = privateKey
            self.serviceAccountEmail = serviceAccountEmail
            self.type = type
        }
    }
}

extension Datadog.GCPServiceAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPServiceAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpServiceAccount = "GCPServiceAccount"
    }
}
