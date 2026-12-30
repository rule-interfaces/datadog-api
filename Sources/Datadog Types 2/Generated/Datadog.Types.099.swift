public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudInventorySyncConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var awsAccountId: String
        public var awsBucketName: String
        public var awsRegion: String
        public var azureClientId: String?
        public var azureContainerName: String?
        public var azureStorageAccountName: String?
        public var azureTenantId: String?
        public var cloudProvider: Datadog.CloudInventorySyncConfigAttributes.CloudProvider?
        public var error: String?
        public var errorCode: String?
        public var gcpBucketName: String?
        public var gcpProjectId: String?
        public var gcpServiceAccountEmail: String?
        public var prefix: String?

        public init(
            awsAccountId: String,
            awsBucketName: String,
            awsRegion: String,
            azureClientId: String? = nil,
            azureContainerName: String? = nil,
            azureStorageAccountName: String? = nil,
            azureTenantId: String? = nil,
            cloudProvider: Datadog.CloudInventorySyncConfigAttributes.CloudProvider? = nil,
            error: String? = nil,
            errorCode: String? = nil,
            gcpBucketName: String? = nil,
            gcpProjectId: String? = nil,
            gcpServiceAccountEmail: String? = nil,
            prefix: String? = nil
        ) {
            self.awsAccountId = awsAccountId
            self.awsBucketName = awsBucketName
            self.awsRegion = awsRegion
            self.azureClientId = azureClientId
            self.azureContainerName = azureContainerName
            self.azureStorageAccountName = azureStorageAccountName
            self.azureTenantId = azureTenantId
            self.cloudProvider = cloudProvider
            self.error = error
            self.errorCode = errorCode
            self.gcpBucketName = gcpBucketName
            self.gcpProjectId = gcpProjectId
            self.gcpServiceAccountEmail = gcpServiceAccountEmail
            self.prefix = prefix
        }
    }
}

extension Datadog.CloudInventorySyncConfigAttributes.CloudProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "gcp": .gcp
            case "azure": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .gcp: "gcp"
        case .azure: "azure"
        case .other(let value): value
        }
    }
}

extension Datadog.CloudInventorySyncConfigAttributes {
    public enum CloudProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcp
        case azure
        case other(String)
    }
}
