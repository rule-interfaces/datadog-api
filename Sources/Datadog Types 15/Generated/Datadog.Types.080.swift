public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertCloudInventorySyncConfigRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var aws: Datadog.CloudInventorySyncConfigAWSRequestAttributes?
        public var azure: Datadog.CloudInventorySyncConfigAzureRequestAttributes?
        public var gcp: Datadog.CloudInventorySyncConfigGCPRequestAttributes?

        public init(
            aws: Datadog.CloudInventorySyncConfigAWSRequestAttributes? = nil,
            azure: Datadog.CloudInventorySyncConfigAzureRequestAttributes? = nil,
            gcp: Datadog.CloudInventorySyncConfigGCPRequestAttributes? = nil
        ) {
            self.aws = aws
            self.azure = azure
            self.gcp = gcp
        }
    }
}
