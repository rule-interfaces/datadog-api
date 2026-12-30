public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPProjectFilterConfig: Hashable, Sendable, JSON.Coded {
        public var filters: [String]?
        public var type: Datadog.GCPProjectFilterConfig.TypeValue?

        public init(filters: [String]? = nil, type: Datadog.GCPProjectFilterConfig.TypeValue? = nil) {
            self.filters = filters
            self.type = type
        }
    }
}

extension Datadog.GCPProjectFilterConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "project_id": .projectId
            case "project_label": .projectLabel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .projectId: "project_id"
        case .projectLabel: "project_label"
        case .other(let value): value
        }
    }
}

extension Datadog.GCPProjectFilterConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case projectId
        case projectLabel
        case other(String)
    }
}
