public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppPipelineEventAttributes: Hashable, Sendable, JSON.Coded {
        public var attributes: JSON?
        public var ciLevel: Datadog.CIAppPipelineEventAttributes.CiLevel?
        public var tags: [String]?

        public init(attributes: JSON? = nil, ciLevel: Datadog.CIAppPipelineEventAttributes.CiLevel? = nil, tags: [String]? = nil) {
            self.attributes = attributes
            self.ciLevel = ciLevel
            self.tags = tags
        }
    }
}

extension Datadog.CIAppPipelineEventAttributes.CiLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pipeline": .pipeline
            case "stage": .stage
            case "job": .job
            case "step": .step
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pipeline: "pipeline"
        case .stage: "stage"
        case .job: "job"
        case .step: "step"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Datadog.CIAppPipelineEventAttributes {
    public enum CiLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pipeline
        case stage
        case job
        case step
        case custom
        case other(String)
    }
}
