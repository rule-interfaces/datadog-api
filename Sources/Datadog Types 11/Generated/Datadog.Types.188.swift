public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentHost: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var hostname: String?
        public var status: String?
        public var versions: [Datadog.FleetDeploymentHostPackage]?

        public init(error: String? = nil, hostname: String? = nil, status: String? = nil, versions: [Datadog.FleetDeploymentHostPackage]? = nil) {
            self.error = error
            self.hostname = hostname
            self.status = status
            self.versions = versions
        }
    }
}
