public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayMapAttributeRemapper: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsArrayMapAttributeRemapper.TypeValue
        public var name: String?
        public var overrideOnConflict: Bool?
        public var preserveSource: Bool?
        public var targetFormat: Datadog.LogsArrayMapAttributeRemapper.TargetFormat?

        public init(
            sources: [String],
            target: String,
            name: String? = nil,
            overrideOnConflict: Bool? = nil,
            preserveSource: Bool? = nil,
            targetFormat: Datadog.LogsArrayMapAttributeRemapper.TargetFormat? = nil
        ) {
            self.sources = sources
            self.target = target
            self.name = name
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.targetFormat = targetFormat
            self.type = .attributeRemapper
        }

        private init(
            sources: [String],
            target: String,
            type: Datadog.LogsArrayMapAttributeRemapper.TypeValue,
            name: String?,
            overrideOnConflict: Bool?,
            preserveSource: Bool?,
            targetFormat: Datadog.LogsArrayMapAttributeRemapper.TargetFormat?
        ) {
            self.sources = sources
            self.target = target
            self.type = type
            self.name = name
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.targetFormat = targetFormat
        }
    }
}

extension Datadog.LogsArrayMapAttributeRemapper.TargetFormat {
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

extension Datadog.LogsArrayMapAttributeRemapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayMapAttributeRemapper {
    public enum TargetFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case string
        case integer
        case double
        case other(String)
    }
}

extension Datadog.LogsArrayMapAttributeRemapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case attributeRemapper = "attribute-remapper"
    }
}
