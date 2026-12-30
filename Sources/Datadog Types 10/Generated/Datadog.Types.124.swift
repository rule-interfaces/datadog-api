public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePageRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var target: Datadog.CreatePageRequestDataAttributesTarget
        public var title: String
        public var urgency: Datadog.CreatePageRequestDataAttributes.Urgency
        public var description: String?
        public var tags: [String]?

        public init(target: Datadog.CreatePageRequestDataAttributesTarget, title: String, urgency: Datadog.CreatePageRequestDataAttributes.Urgency, description: String? = nil, tags: [String]? = nil) {
            self.target = target
            self.title = title
            self.urgency = urgency
            self.description = description
            self.tags = tags
        }
    }
}

extension Datadog.CreatePageRequestDataAttributes.Urgency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Datadog.CreatePageRequestDataAttributes {
    public enum Urgency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case other(String)
    }
}
