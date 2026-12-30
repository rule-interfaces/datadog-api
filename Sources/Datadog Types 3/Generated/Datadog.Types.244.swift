public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentHostPackage: Hashable, Sendable, JSON.Coded {
        public var currentVersion: String?
        public var initialVersion: String?
        public var packageName: String?
        public var targetVersion: String?

        public init(currentVersion: String? = nil, initialVersion: String? = nil, packageName: String? = nil, targetVersion: String? = nil) {
            self.currentVersion = currentVersion
            self.initialVersion = initialVersion
            self.packageName = packageName
            self.targetVersion = targetVersion
        }
    }
}
