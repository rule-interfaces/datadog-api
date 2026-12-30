public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var commit: Datadog.ScaRequestDataAttributesCommit?
        public var dependencies: [Datadog.ScaRequestDataAttributesDependenciesItems]?
        public var env: String?
        public var files: [Datadog.ScaRequestDataAttributesFilesItems]?
        public var relations: [Datadog.ScaRequestDataAttributesRelationsItems]?
        public var repository: Datadog.ScaRequestDataAttributesRepository?
        public var scanStartTimestamp: Datadog.ScaRequestDataAttributesScanStartTimestamp?
        public var service: String?
        public var tags: Datadog.ScaRequestDataAttributesTags?
        public var vulnerabilities: [Datadog.ScaRequestDataAttributesVulnerabilitiesItems]?

        public init(
            commit: Datadog.ScaRequestDataAttributesCommit? = nil,
            dependencies: [Datadog.ScaRequestDataAttributesDependenciesItems]? = nil,
            env: String? = nil,
            files: [Datadog.ScaRequestDataAttributesFilesItems]? = nil,
            relations: [Datadog.ScaRequestDataAttributesRelationsItems]? = nil,
            repository: Datadog.ScaRequestDataAttributesRepository? = nil,
            scanStartTimestamp: Datadog.ScaRequestDataAttributesScanStartTimestamp? = nil,
            service: String? = nil,
            tags: Datadog.ScaRequestDataAttributesTags? = nil,
            vulnerabilities: [Datadog.ScaRequestDataAttributesVulnerabilitiesItems]? = nil
        ) {
            self.commit = commit
            self.dependencies = dependencies
            self.env = env
            self.files = files
            self.relations = relations
            self.repository = repository
            self.scanStartTimestamp = scanStartTimestamp
            self.service = service
            self.tags = tags
            self.vulnerabilities = vulnerabilities
        }
    }
}
