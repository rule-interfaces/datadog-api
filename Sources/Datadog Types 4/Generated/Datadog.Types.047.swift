public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var projectId: String
        public var config: JSON?
        public var datasetId: String?
        public var datasetVersion: Int64?
        public var description: String?
        public var ensureUnique: Bool?
        public var metadata: JSON?
        public var parentExperimentId: String?
        public var runCount: Int32?

        public init(
            name: String,
            projectId: String,
            config: JSON? = nil,
            datasetId: String? = nil,
            datasetVersion: Int64? = nil,
            description: String? = nil,
            ensureUnique: Bool? = nil,
            metadata: JSON? = nil,
            parentExperimentId: String? = nil,
            runCount: Int32? = nil
        ) {
            self.name = name
            self.projectId = projectId
            self.config = config
            self.datasetId = datasetId
            self.datasetVersion = datasetVersion
            self.description = description
            self.ensureUnique = ensureUnique
            self.metadata = metadata
            self.parentExperimentId = parentExperimentId
            self.runCount = runCount
        }
    }
}
