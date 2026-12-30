public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetDeploymentV2DetailAgent: Hashable, Sendable, JSON.Coded {
        public var error: String?
        public var hostname: String?
        public var runningStep: String?
        public var status: String?
        public var statusDetails: String?
        public var versions: [Datadog.FleetDeploymentHostPackage]?

        public init(
            error: String? = nil,
            hostname: String? = nil,
            runningStep: String? = nil,
            status: String? = nil,
            statusDetails: String? = nil,
            versions: [Datadog.FleetDeploymentHostPackage]? = nil
        ) {
            self.error = error
            self.hostname = hostname
            self.runningStep = runningStep
            self.status = status
            self.statusDetails = statusDetails
            self.versions = versions
        }
    }
}
