public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagDescriptionAttributes: Hashable, Sendable, JSON.Coded {
        public var cloud: String
        public var createdAt: String
        public var description: String
        public var source: Datadog.CostTagDescriptionAttributes.Source
        public var tagKey: String
        public var updatedAt: String

        public init(cloud: String, createdAt: String, description: String, source: Datadog.CostTagDescriptionAttributes.Source, tagKey: String, updatedAt: String) {
            self.cloud = cloud
            self.createdAt = createdAt
            self.description = description
            self.source = source
            self.tagKey = tagKey
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.CostTagDescriptionAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "human": .human
            case "ai_generated": .aiGenerated
            case "datadog": .datadog
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .human: "human"
        case .aiGenerated: "ai_generated"
        case .datadog: "datadog"
        case .other(let value): value
        }
    }
}

extension Datadog.CostTagDescriptionAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case human
        case aiGenerated
        case datadog
        case other(String)
    }
}
