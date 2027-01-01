public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupImageUpdate: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var advisoryCount: Int64
        public var exploitableCveCount: Int64
        public var fileCount: Int64
        public var groupingLocation: String
        public var locationIsFilename: Bool
        public var remediationKind: String
        public var repositoryId: String
        public var targetVersion: String?

        public init(
            action: String,
            advisoryCount: Int64,
            exploitableCveCount: Int64,
            fileCount: Int64,
            groupingLocation: String,
            locationIsFilename: Bool,
            remediationKind: String,
            repositoryId: String,
            targetVersion: String? = nil
        ) {
            self.action = action
            self.advisoryCount = advisoryCount
            self.exploitableCveCount = exploitableCveCount
            self.fileCount = fileCount
            self.groupingLocation = groupingLocation
            self.locationIsFilename = locationIsFilename
            self.remediationKind = remediationKind
            self.repositoryId = repositoryId
            self.targetVersion = targetVersion
        }
    }
}
