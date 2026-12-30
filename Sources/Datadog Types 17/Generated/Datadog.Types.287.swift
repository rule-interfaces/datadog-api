public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPServiceAccountUpdate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GCPServiceAccountUpdate.TypeValue
        public var privateKey: Datadog.GCPServiceAccountUpdatePrivateKey?
        public var serviceAccountEmail: Datadog.GCPServiceAccountUpdateServiceAccountEmail?

        public init(privateKey: Datadog.GCPServiceAccountUpdatePrivateKey? = nil, serviceAccountEmail: Datadog.GCPServiceAccountUpdateServiceAccountEmail? = nil) {
            self.privateKey = privateKey
            self.serviceAccountEmail = serviceAccountEmail
            self.type = .gcpServiceAccount
        }

        private init(
            type: Datadog.GCPServiceAccountUpdate.TypeValue,
            privateKey: Datadog.GCPServiceAccountUpdatePrivateKey?,
            serviceAccountEmail: Datadog.GCPServiceAccountUpdateServiceAccountEmail?
        ) {
            self.type = type
            self.privateKey = privateKey
            self.serviceAccountEmail = serviceAccountEmail
        }
    }
}

extension Datadog.GCPServiceAccountUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPServiceAccountUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpServiceAccount = "GCPServiceAccount"
    }
}
