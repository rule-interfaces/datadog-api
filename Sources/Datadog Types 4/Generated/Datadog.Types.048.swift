public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsExperimentUpdateDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var datasetId: String?
        public var description: String?
        public var error: String?
        public var metadata: JSON?
        public var name: String?
        public var status: Datadog.LLMObsExperimentUpdateDataAttributesRequest.Status?

        public init(
            datasetId: String? = nil,
            description: String? = nil,
            error: String? = nil,
            metadata: JSON? = nil,
            name: String? = nil,
            status: Datadog.LLMObsExperimentUpdateDataAttributesRequest.Status? = nil
        ) {
            self.datasetId = datasetId
            self.description = description
            self.error = error
            self.metadata = metadata
            self.name = name
            self.status = status
        }
    }
}

extension Datadog.LLMObsExperimentUpdateDataAttributesRequest.Status {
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

extension Datadog.LLMObsExperimentUpdateDataAttributesRequest {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case interrupted
        case other(String)
    }
}
