public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultOCSPCertificate: Hashable, Sendable, JSON.Coded {
        public var revocationReason: String?
        public var revocationTime: Int64?
        public var serialNumber: String?

        public init(revocationReason: String? = nil, revocationTime: Int64? = nil, serialNumber: String? = nil) {
            self.revocationReason = revocationReason
            self.revocationTime = revocationTime
            self.serialNumber = serialNumber
        }
    }
}
