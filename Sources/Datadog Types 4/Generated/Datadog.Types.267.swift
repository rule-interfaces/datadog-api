public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsSchemaRemapper: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsSchemaRemapper.TypeValue
        public var overrideOnConflict: Bool?
        public var preserveSource: Bool?
        public var targetFormat: Datadog.LogsSchemaRemapper.TargetFormat?

        public init(name: String, sources: [String], target: String, overrideOnConflict: Bool? = nil, preserveSource: Bool? = nil, targetFormat: Datadog.LogsSchemaRemapper.TargetFormat? = nil) {
            self.name = name
            self.sources = sources
            self.target = target
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.targetFormat = targetFormat
            self.type = .schemaRemapper
        }

        private init(
            name: String,
            sources: [String],
            target: String,
            type: Datadog.LogsSchemaRemapper.TypeValue,
            overrideOnConflict: Bool?,
            preserveSource: Bool?,
            targetFormat: Datadog.LogsSchemaRemapper.TargetFormat?
        ) {
            self.name = name
            self.sources = sources
            self.target = target
            self.type = type
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.targetFormat = targetFormat
        }
    }
}

extension Datadog.LogsSchemaRemapper.TargetFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "string": .string
            case "integer": .integer
            case "double": .double
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .string: "string"
        case .integer: "integer"
        case .double: "double"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsSchemaRemapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsSchemaRemapper {
    public enum TargetFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case string
        case integer
        case double
        case other(String)
    }
}

extension Datadog.LogsSchemaRemapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case schemaRemapper = "schema-remapper"
    }
}
