import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSServiceAccount: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GCPSTSServiceAccount.TypeValue.gcpServiceAccount)
        public let type: Datadog.GCPSTSServiceAccount.TypeValue
        public var attributes: Datadog.GCPSTSServiceAccountAttributes?
        public var id: String?
        public var meta: Datadog.GCPServiceAccountMeta?

        public init(attributes: Datadog.GCPSTSServiceAccountAttributes? = nil, id: String? = nil, meta: Datadog.GCPServiceAccountMeta? = nil) {
            self.attributes = attributes
            self.id = id
            self.meta = meta
            self.type = .gcpServiceAccount
        }

        private init(type: Datadog.GCPSTSServiceAccount.TypeValue, attributes: Datadog.GCPSTSServiceAccountAttributes?, id: String?, meta: Datadog.GCPServiceAccountMeta?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.meta = meta
        }
    }
}

extension Datadog.GCPSTSServiceAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPSTSServiceAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpServiceAccount = "gcp_service_account"
    }
}
