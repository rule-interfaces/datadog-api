public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSnapshotDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var widgetDefinition: JSON
        public var additionalConfig: Datadog.CreateSnapshotAdditionalConfig?
        public var height: Int64?
        public var isAuthenticated: Bool?
        public var ttl: Datadog.CreateSnapshotDataAttributesRequest.Ttl?
        public var width: Int64?

        public init(
            end: Int64,
            start: Int64,
            widgetDefinition: JSON,
            additionalConfig: Datadog.CreateSnapshotAdditionalConfig? = nil,
            height: Int64? = nil,
            isAuthenticated: Bool? = nil,
            ttl: Datadog.CreateSnapshotDataAttributesRequest.Ttl? = nil,
            width: Int64? = nil
        ) {
            self.end = end
            self.start = start
            self.widgetDefinition = widgetDefinition
            self.additionalConfig = additionalConfig
            self.height = height
            self.isAuthenticated = isAuthenticated
            self.ttl = ttl
            self.width = width
        }
    }
}

extension Datadog.CreateSnapshotDataAttributesRequest.Ttl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "30d": ._30D
            case "60d": ._60D
            case "90d": ._90D
            case "1y": ._1Y
            case "2y": ._2Y
            case "inf": .inf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._30D: "30d"
        case ._60D: "60d"
        case ._90D: "90d"
        case ._1Y: "1y"
        case ._2Y: "2y"
        case .inf: "inf"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateSnapshotDataAttributesRequest {
    public enum Ttl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _30D
        case _60D
        case _90D
        case _1Y
        case _2Y
        case inf
        case other(String)
    }
}
