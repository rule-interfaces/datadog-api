public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapLayout: Hashable, Sendable, JSON.Coded {
        public var direction: Datadog.TopologyMapLayout.Direction
        public let type: Datadog.TopologyMapLayout.TypeValue

        public init(direction: Datadog.TopologyMapLayout.Direction) {
            self.direction = direction
            self.type = .hierarchical
        }

        private init(direction: Datadog.TopologyMapLayout.Direction, type: Datadog.TopologyMapLayout.TypeValue) {
            self.direction = direction
            self.type = type
        }
    }
}

extension Datadog.TopologyMapLayout.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "top-to-bottom": .topToBottom
            case "bottom-to-top": .bottomToTop
            case "left-to-right": .leftToRight
            case "right-to-left": .rightToLeft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .topToBottom: "top-to-bottom"
        case .bottomToTop: "bottom-to-top"
        case .leftToRight: "left-to-right"
        case .rightToLeft: "right-to-left"
        case .other(let value): value
        }
    }
}

extension Datadog.TopologyMapLayout.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapLayout {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case topToBottom
        case bottomToTop
        case leftToRight
        case rightToLeft
        case other(String)
    }
}

extension Datadog.TopologyMapLayout {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hierarchical
    }
}
