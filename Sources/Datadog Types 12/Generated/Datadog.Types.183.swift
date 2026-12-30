public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var projectId: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var aggregateData: JSON?
        public var author: Datadog.LLMObsExperimentUser?
        public var config: JSON?
        public var datasetId: String?
        public var datasetName: String?
        public var datasetVersion: Int64?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var error: String?
        public var experiment: String?
        public var metadata: JSON?
        public var parentExperimentId: String?
        public var runCount: Int32?
        public var status: Datadog.LLMObsExperimentDataAttributesResponse.Status?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            projectId: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            aggregateData: JSON? = nil,
            author: Datadog.LLMObsExperimentUser? = nil,
            config: JSON? = nil,
            datasetId: String? = nil,
            datasetName: String? = nil,
            datasetVersion: Int64? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            error: String? = nil,
            experiment: String? = nil,
            metadata: JSON? = nil,
            parentExperimentId: String? = nil,
            runCount: Int32? = nil,
            status: Datadog.LLMObsExperimentDataAttributesResponse.Status? = nil
        ) {
            self.createdAt = createdAt
            self.name = name
            self.projectId = projectId
            self.updatedAt = updatedAt
            self.aggregateData = aggregateData
            self.author = author
            self.config = config
            self.datasetId = datasetId
            self.datasetName = datasetName
            self.datasetVersion = datasetVersion
            self.deletedAt = deletedAt
            self.description = description
            self.error = error
            self.experiment = experiment
            self.metadata = metadata
            self.parentExperimentId = parentExperimentId
            self.runCount = runCount
            self.status = status
        }
    }
}

extension Datadog.LLMObsExperimentDataAttributesResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "interrupted": .interrupted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .interrupted: "interrupted"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsExperimentDataAttributesResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case interrupted
        case other(String)
    }
}
