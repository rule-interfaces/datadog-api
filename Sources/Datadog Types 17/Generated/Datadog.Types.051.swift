import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSServiceAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GCPSTSServiceAccountUpdateRequestData.TypeValue.gcpServiceAccount)
        public let type: Datadog.GCPSTSServiceAccountUpdateRequestData.TypeValue
        public var attributes: Datadog.GCPSTSServiceAccountAttributes?
        public var id: String?

        public init(attributes: Datadog.GCPSTSServiceAccountAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .gcpServiceAccount
        }

        private init(type: Datadog.GCPSTSServiceAccountUpdateRequestData.TypeValue, attributes: Datadog.GCPSTSServiceAccountAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GCPSTSServiceAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPSTSServiceAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpServiceAccount = "gcp_service_account"
    }
}
