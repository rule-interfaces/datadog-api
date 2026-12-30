public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2DetailAttributes: Hashable, Sendable, JSON.Coded {
        public var author: String?
        public var canceledHosts: Int64?
        public var configOperations: [Datadog.FleetDeploymentOperation]?
        public var durationSeconds: Int64?
        public var errorSummary: String?
        public var estimatedFinishedAt: Int64?
        public var failedHosts: Int64?
        public var highLevelStatus: String?
        public var hosts: [Datadog.FleetDeploymentV2DetailAgent]?
        public var isScheduled: Bool?
        public var query: String?
        public var runningHosts: Int64?
        public var scheduleId: String?
        public var skippedHosts: Int64?
        public var succeededHosts: Int64?
        public var targetVersions: [String]?
        public var totalHosts: Int64?
        public var updateType: String?

        public init(
            author: String? = nil,
            canceledHosts: Int64? = nil,
            configOperations: [Datadog.FleetDeploymentOperation]? = nil,
            durationSeconds: Int64? = nil,
            errorSummary: String? = nil,
            estimatedFinishedAt: Int64? = nil,
            failedHosts: Int64? = nil,
            highLevelStatus: String? = nil,
            hosts: [Datadog.FleetDeploymentV2DetailAgent]? = nil,
            isScheduled: Bool? = nil,
            query: String? = nil,
            runningHosts: Int64? = nil,
            scheduleId: String? = nil,
            skippedHosts: Int64? = nil,
            succeededHosts: Int64? = nil,
            targetVersions: [String]? = nil,
            totalHosts: Int64? = nil,
            updateType: String? = nil
        ) {
            self.author = author
            self.canceledHosts = canceledHosts
            self.configOperations = configOperations
            self.durationSeconds = durationSeconds
            self.errorSummary = errorSummary
            self.estimatedFinishedAt = estimatedFinishedAt
            self.failedHosts = failedHosts
            self.highLevelStatus = highLevelStatus
            self.hosts = hosts
            self.isScheduled = isScheduled
            self.query = query
            self.runningHosts = runningHosts
            self.scheduleId = scheduleId
            self.skippedHosts = skippedHosts
            self.succeededHosts = succeededHosts
            self.targetVersions = targetVersions
            self.totalHosts = totalHosts
            self.updateType = updateType
        }
    }
}
