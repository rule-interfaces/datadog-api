public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultOCSPResponse: Hashable, Sendable, JSON.Coded {
        public var certificate: Datadog.SyntheticsTestResultOCSPCertificate?
        public var status: String?
        public var updates: Datadog.SyntheticsTestResultOCSPUpdates?

        public init(certificate: Datadog.SyntheticsTestResultOCSPCertificate? = nil, status: String? = nil, updates: Datadog.SyntheticsTestResultOCSPUpdates? = nil) {
            self.certificate = certificate
            self.status = status
            self.updates = updates
        }
    }
}
