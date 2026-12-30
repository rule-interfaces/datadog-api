public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateResolvedReasonAttributes: Hashable, Sendable, JSON.Coded {
        public var securityResolvedReason: String

        public init(securityResolvedReason: String) {
            self.securityResolvedReason = securityResolvedReason
        }
    }
}
