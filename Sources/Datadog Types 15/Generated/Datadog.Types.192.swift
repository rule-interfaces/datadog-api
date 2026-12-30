public import Coder
import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSSLCertificate: Hashable, Sendable, JSON.Coded {
        public var cipher: String?
        public var exponent: Double?
        @Named("extKeyUsage")
        public var extKeyUsage: [String]?
        public var fingerprint: String?
        public var fingerprint256: String?
        public var issuer: Datadog.SyntheticsSSLCertificateIssuer?
        public var modulus: String?
        public var `protocol`: String?
        @Named("serialNumber")
        public var serialNumber: String?
        public var subject: Datadog.SyntheticsSSLCertificateSubject?
        @Named("validFrom")
        public var validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("validTo")
        public var validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            cipher: String? = nil,
            exponent: Double? = nil,
            extKeyUsage: [String]? = nil,
            fingerprint: String? = nil,
            fingerprint256: String? = nil,
            issuer: Datadog.SyntheticsSSLCertificateIssuer? = nil,
            modulus: String? = nil,
            protocol: String? = nil,
            serialNumber: String? = nil,
            subject: Datadog.SyntheticsSSLCertificateSubject? = nil,
            validFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.cipher = cipher
            self.exponent = exponent
            self.extKeyUsage = extKeyUsage
            self.fingerprint = fingerprint
            self.fingerprint256 = fingerprint256
            self.issuer = issuer
            self.modulus = modulus
            self.`protocol` = `protocol`
            self.serialNumber = serialNumber
            self.subject = subject
            self.validFrom = validFrom
            self.validTo = validTo
        }
    }
}
