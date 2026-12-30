public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSManagedPolicyValidationResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var status: Datadog.AWSManagedPolicyValidationResponseAttributes.Status
        public var iamIdentityName: String?

        public init(status: Datadog.AWSManagedPolicyValidationResponseAttributes.Status, iamIdentityName: String? = nil) {
            self.status = status
            self.iamIdentityName = iamIdentityName
        }
    }
}

extension Datadog.AWSManagedPolicyValidationResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALIDATION_STATUS_UNSPECIFIED": .validationStatusUnspecified
            case "VALIDATION_STATUS_OK": .validationStatusOk
            case "VALIDATION_STATUS_MISSING_POLICY": .validationStatusMissingPolicy
            case "VALIDATION_STATUS_CREDENTIAL_ERROR": .validationStatusCredentialError
            case "VALIDATION_STATUS_PERMISSION_ERROR": .validationStatusPermissionError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validationStatusUnspecified: "VALIDATION_STATUS_UNSPECIFIED"
        case .validationStatusOk: "VALIDATION_STATUS_OK"
        case .validationStatusMissingPolicy: "VALIDATION_STATUS_MISSING_POLICY"
        case .validationStatusCredentialError: "VALIDATION_STATUS_CREDENTIAL_ERROR"
        case .validationStatusPermissionError: "VALIDATION_STATUS_PERMISSION_ERROR"
        case .other(let value): value
        }
    }
}

extension Datadog.AWSManagedPolicyValidationResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validationStatusUnspecified
        case validationStatusOk
        case validationStatusMissingPolicy
        case validationStatusCredentialError
        case validationStatusPermissionError
        case other(String)
    }
}
