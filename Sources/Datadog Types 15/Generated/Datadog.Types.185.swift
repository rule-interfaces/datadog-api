public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestRequestCertificate: Hashable, Sendable, JSON.Coded {
        public var cert: Datadog.SyntheticsTestRequestCertificateItem?
        public var key: Datadog.SyntheticsTestRequestCertificateItem?

        public init(cert: Datadog.SyntheticsTestRequestCertificateItem? = nil, key: Datadog.SyntheticsTestRequestCertificateItem? = nil) {
            self.cert = cert
            self.key = key
        }
    }
}
