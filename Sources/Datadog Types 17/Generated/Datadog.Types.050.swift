import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSServiceAccountData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GCPSTSServiceAccountData.TypeValue.gcpServiceAccount)
        public let type: Datadog.GCPSTSServiceAccountData.TypeValue
        public var attributes: Datadog.GCPSTSServiceAccountAttributes?

        public init(attributes: Datadog.GCPSTSServiceAccountAttributes? = nil) {
            self.attributes = attributes
            self.type = .gcpServiceAccount
        }

        private init(type: Datadog.GCPSTSServiceAccountData.TypeValue, attributes: Datadog.GCPSTSServiceAccountAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GCPSTSServiceAccountData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPSTSServiceAccountData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpServiceAccount = "gcp_service_account"
    }
}
