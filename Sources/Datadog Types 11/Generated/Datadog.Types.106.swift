import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSDelegateAccount: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.GCPSTSDelegateAccount.TypeValue.gcpStsDelegate)
        public let type: Datadog.GCPSTSDelegateAccount.TypeValue
        public var attributes: Datadog.GCPSTSDelegateAccountAttributes?
        public var id: String?

        public init(attributes: Datadog.GCPSTSDelegateAccountAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .gcpStsDelegate
        }

        private init(type: Datadog.GCPSTSDelegateAccount.TypeValue, attributes: Datadog.GCPSTSDelegateAccountAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.GCPSTSDelegateAccount.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GCPSTSDelegateAccount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case gcpStsDelegate = "gcp_sts_delegate"
    }
}
