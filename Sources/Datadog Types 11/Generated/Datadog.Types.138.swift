public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPublicProtocolListResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var experimentCount: Int64
        public var name: String
        public var status: Datadog.ExperimentsPublicProtocolListResponseDataAttributes.Status
        public var updatedAt: String
        public var description: String?
        public var primaryMetric: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType?
        public var primaryMetricId: String?
        public var subjectType: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType?
        public var subjectTypeId: String?

        public init(
            experimentCount: Int64,
            name: String,
            status: Datadog.ExperimentsPublicProtocolListResponseDataAttributes.Status,
            updatedAt: String,
            description: String? = nil,
            primaryMetric: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType? = nil,
            primaryMetricId: String? = nil,
            subjectType: Datadog.ExperimentsPublicProtocolResponseDataAttributesSubjectType? = nil,
            subjectTypeId: String? = nil
        ) {
            self.experimentCount = experimentCount
            self.name = name
            self.status = status
            self.updatedAt = updatedAt
            self.description = description
            self.primaryMetric = primaryMetric
            self.primaryMetricId = primaryMetricId
            self.subjectType = subjectType
            self.subjectTypeId = subjectTypeId
        }
    }
}

extension Datadog.ExperimentsPublicProtocolListResponseDataAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PUBLISHED": .published
            case "ARCHIVED": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .published: "PUBLISHED"
        case .archived: "ARCHIVED"
        case .other(let value): value
        }
    }
}

extension Datadog.ExperimentsPublicProtocolListResponseDataAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case published
        case archived
        case other(String)
    }
}
