public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigValidationIssue: Hashable, Sendable, JSON.Coded {
        public var code: Datadog.AWSCcmConfigValidationIssue.Code
        public var description: String

        public init(code: Datadog.AWSCcmConfigValidationIssue.Code, description: String) {
            self.code = code
            self.description = description
        }
    }
}

extension Datadog.AWSCcmConfigValidationIssue.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ISSUE_CODE_UNSPECIFIED": .issueCodeUnspecified
            case "CREDENTIAL_ERROR": .credentialError
            case "BUCKET_NAME_INVALID_GOVCLOUD": .bucketNameInvalidGovcloud
            case "S3_LIST_PERMISSION_MISSING": .s3ListPermissionMissing
            case "S3_GET_PERMISSION_MISSING": .s3GetPermissionMissing
            case "S3_BUCKET_REGION_MISMATCH": .s3BucketRegionMismatch
            case "S3_BUCKET_NOT_ACCESSIBLE": .s3BucketNotAccessible
            case "EXPORT_LIST_PERMISSION_MISSING": .exportListPermissionMissing
            case "EXPORT_GET_PERMISSION_MISSING": .exportGetPermissionMissing
            case "EXPORT_NOT_FOUND": .exportNotFound
            case "EXPORT_STATUS_UNHEALTHY": .exportStatusUnhealthy
            case "TIME_GRANULARITY_INVALID": .timeGranularityInvalid
            case "FILE_FORMAT_INVALID": .fileFormatInvalid
            case "INCLUDE_RESOURCES_DISABLED": .includeResourcesDisabled
            case "REFRESH_CADENCE_INVALID": .refreshCadenceInvalid
            case "OVERWRITE_MODE_INVALID": .overwriteModeInvalid
            case "QUERY_STATEMENT_INVALID": .queryStatementInvalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issueCodeUnspecified: "ISSUE_CODE_UNSPECIFIED"
        case .credentialError: "CREDENTIAL_ERROR"
        case .bucketNameInvalidGovcloud: "BUCKET_NAME_INVALID_GOVCLOUD"
        case .s3ListPermissionMissing: "S3_LIST_PERMISSION_MISSING"
        case .s3GetPermissionMissing: "S3_GET_PERMISSION_MISSING"
        case .s3BucketRegionMismatch: "S3_BUCKET_REGION_MISMATCH"
        case .s3BucketNotAccessible: "S3_BUCKET_NOT_ACCESSIBLE"
        case .exportListPermissionMissing: "EXPORT_LIST_PERMISSION_MISSING"
        case .exportGetPermissionMissing: "EXPORT_GET_PERMISSION_MISSING"
        case .exportNotFound: "EXPORT_NOT_FOUND"
        case .exportStatusUnhealthy: "EXPORT_STATUS_UNHEALTHY"
        case .timeGranularityInvalid: "TIME_GRANULARITY_INVALID"
        case .fileFormatInvalid: "FILE_FORMAT_INVALID"
        case .includeResourcesDisabled: "INCLUDE_RESOURCES_DISABLED"
        case .refreshCadenceInvalid: "REFRESH_CADENCE_INVALID"
        case .overwriteModeInvalid: "OVERWRITE_MODE_INVALID"
        case .queryStatementInvalid: "QUERY_STATEMENT_INVALID"
        case .other(let value): value
        }
    }
}

extension Datadog.AWSCcmConfigValidationIssue {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issueCodeUnspecified
        case credentialError
        case bucketNameInvalidGovcloud
        case s3ListPermissionMissing
        case s3GetPermissionMissing
        case s3BucketRegionMismatch
        case s3BucketNotAccessible
        case exportListPermissionMissing
        case exportGetPermissionMissing
        case exportNotFound
        case exportStatusUnhealthy
        case timeGranularityInvalid
        case fileFormatInvalid
        case includeResourcesDisabled
        case refreshCadenceInvalid
        case overwriteModeInvalid
        case queryStatementInvalid
        case other(String)
    }
}
