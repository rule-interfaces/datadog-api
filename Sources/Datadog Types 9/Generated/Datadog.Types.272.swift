public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApmStatsQueryDefinition: Hashable, Sendable, JSON.Coded {
        public var env: String
        public var name: String
        public var primaryTag: String
        public var rowType: Datadog.ApmStatsQueryDefinition.RowType
        public var service: String
        public var columns: [Datadog.ApmStatsQueryColumnType]?
        public var resource: String?

        public init(
            env: String,
            name: String,
            primaryTag: String,
            rowType: Datadog.ApmStatsQueryDefinition.RowType,
            service: String,
            columns: [Datadog.ApmStatsQueryColumnType]? = nil,
            resource: String? = nil
        ) {
            self.env = env
            self.name = name
            self.primaryTag = primaryTag
            self.rowType = rowType
            self.service = service
            self.columns = columns
            self.resource = resource
        }
    }
}

extension Datadog.ApmStatsQueryDefinition.RowType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "service": .service
            case "resource": .resource
            case "span": .span
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .service: "service"
        case .resource: "resource"
        case .span: "span"
        case .other(let value): value
        }
    }
}

extension Datadog.ApmStatsQueryDefinition {
    public enum RowType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case service
        case resource
        case span
        case other(String)
    }
}
