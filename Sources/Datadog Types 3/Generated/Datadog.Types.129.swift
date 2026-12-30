public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPSTSDelegateAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var delegateAccountEmail: String?

        public init(delegateAccountEmail: String? = nil) {
            self.delegateAccountEmail = delegateAccountEmail
        }
    }
}
