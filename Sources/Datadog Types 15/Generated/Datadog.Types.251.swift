public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultCertificate: Hashable, Sendable, JSON.Coded {
        public var cipher: String?
        public var exponent: Int64?
        public var extKeyUsage: [String]?
        public var fingerprint: String?
        public var fingerprint256: String?
        public var issuer: [String: String]?
        public var modulus: String?
        public var `protocol`: String?
        public var serialNumber: String?
        public var subject: [String: String]?
        public var tlsVersion: Double?
        public var valid: Datadog.SyntheticsTestResultCertificateValidity?

        public init(
            cipher: String? = nil,
            exponent: Int64? = nil,
            extKeyUsage: [String]? = nil,
            fingerprint: String? = nil,
            fingerprint256: String? = nil,
            issuer: [String: String]? = nil,
            modulus: String? = nil,
            protocol: String? = nil,
            serialNumber: String? = nil,
            subject: [String: String]? = nil,
            tlsVersion: Double? = nil,
            valid: Datadog.SyntheticsTestResultCertificateValidity? = nil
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
            self.tlsVersion = tlsVersion
            self.valid = valid
        }
    }
}
