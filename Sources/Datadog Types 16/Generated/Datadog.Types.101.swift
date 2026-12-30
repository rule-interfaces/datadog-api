public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var typeId: String
        public var attributes: [String: [String]]?
        public var customAttributes: [String: Datadog.CustomAttributeValue]?
        public var description: String?
        public var insights: [Datadog.CaseInsight]?
        public var priority: Datadog.CaseCreateAttributes.Priority?
        public var statusName: String?

        public init(
            title: String,
            typeId: String,
            attributes: [String: [String]]? = nil,
            customAttributes: [String: Datadog.CustomAttributeValue]? = nil,
            description: String? = nil,
            insights: [Datadog.CaseInsight]? = nil,
            priority: Datadog.CaseCreateAttributes.Priority? = nil,
            statusName: String? = nil
        ) {
            self.title = title
            self.typeId = typeId
            self.attributes = attributes
            self.customAttributes = customAttributes
            self.description = description
            self.insights = insights
            self.priority = priority
            self.statusName = statusName
        }
    }
}

extension Datadog.CaseCreateAttributes.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_DEFINED": .notDefined
            case "P1": .p1
            case "P2": .p2
            case "P3": .p3
            case "P4": .p4
            case "P5": .p5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notDefined: "NOT_DEFINED"
        case .p1: "P1"
        case .p2: "P2"
        case .p3: "P3"
        case .p4: "P4"
        case .p5: "P5"
        case .other(let value): value
        }
    }
}

extension Datadog.CaseCreateAttributes {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notDefined
        case p1
        case p2
        case p3
        case p4
        case p5
        case other(String)
    }
}
