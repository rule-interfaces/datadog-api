public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionFilterMeta: Hashable, Sendable, JSON.Coded {
        public var editionMode: Datadog.RUMRetentionFilterMeta.EditionMode?
        public var source: Datadog.RUMRetentionFilterMeta.Source?
        public var updatedAt: Int64?
        public var updatedByHandle: String?

        public init(editionMode: Datadog.RUMRetentionFilterMeta.EditionMode? = nil, source: Datadog.RUMRetentionFilterMeta.Source? = nil, updatedAt: Int64? = nil, updatedByHandle: String? = nil) {
            self.editionMode = editionMode
            self.source = source
            self.updatedAt = updatedAt
            self.updatedByHandle = updatedByHandle
        }
    }
}

extension Datadog.RUMRetentionFilterMeta.EditionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "complete": .complete
            case "limited": .limited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .complete: "complete"
        case .limited: "limited"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterMeta.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "ui": .ui
            case "terraform": .terraform
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .ui: "ui"
        case .terraform: "terraform"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMRetentionFilterMeta {
    public enum EditionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case complete
        case limited
        case other(String)
    }
}

extension Datadog.RUMRetentionFilterMeta {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case ui
        case terraform
        case unknown
        case other(String)
    }
}
