public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2Attributes: Hashable, Sendable, JSON.Coded {
        public var author: String?
        public var configOperations: [Datadog.FleetDeploymentOperation]?
        public var durationSeconds: Int64?
        public var errorSummary: String?
        public var estimatedFinishedAt: Int64?
        public var finishedAt: Int64?
        public var isScheduled: Bool?
        public var query: String?
        public var scheduleId: String?
        public var startedAt: Int64?
        public var status: String?
        public var targetVersions: [String]?
        public var totalHosts: Int64?
        public var updateType: String?

        public init(
            author: String? = nil,
            configOperations: [Datadog.FleetDeploymentOperation]? = nil,
            durationSeconds: Int64? = nil,
            errorSummary: String? = nil,
            estimatedFinishedAt: Int64? = nil,
            finishedAt: Int64? = nil,
            isScheduled: Bool? = nil,
            query: String? = nil,
            scheduleId: String? = nil,
            startedAt: Int64? = nil,
            status: String? = nil,
            targetVersions: [String]? = nil,
            totalHosts: Int64? = nil,
            updateType: String? = nil
        ) {
            self.author = author
            self.configOperations = configOperations
            self.durationSeconds = durationSeconds
            self.errorSummary = errorSummary
            self.estimatedFinishedAt = estimatedFinishedAt
            self.finishedAt = finishedAt
            self.isScheduled = isScheduled
            self.query = query
            self.scheduleId = scheduleId
            self.startedAt = startedAt
            self.status = status
            self.targetVersions = targetVersions
            self.totalHosts = totalHosts
            self.updateType = updateType
        }
    }
}
