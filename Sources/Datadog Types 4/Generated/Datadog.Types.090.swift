public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsAttributeRemapper: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsAttributeRemapper.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var overrideOnConflict: Bool?
        public var preserveSource: Bool?
        public var sourceType: String?
        public var targetFormat: Datadog.LogsAttributeRemapper.TargetFormat?
        public var targetType: String?

        public init(
            sources: [String],
            target: String,
            isEnabled: Bool? = nil,
            name: String? = nil,
            overrideOnConflict: Bool? = nil,
            preserveSource: Bool? = nil,
            sourceType: String? = nil,
            targetFormat: Datadog.LogsAttributeRemapper.TargetFormat? = nil,
            targetType: String? = nil
        ) {
            self.sources = sources
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.sourceType = sourceType
            self.targetFormat = targetFormat
            self.targetType = targetType
            self.type = .attributeRemapper
        }

        private init(
            sources: [String],
            target: String,
            type: Datadog.LogsAttributeRemapper.TypeValue,
            isEnabled: Bool?,
            name: String?,
            overrideOnConflict: Bool?,
            preserveSource: Bool?,
            sourceType: String?,
            targetFormat: Datadog.LogsAttributeRemapper.TargetFormat?,
            targetType: String?
        ) {
            self.sources = sources
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.overrideOnConflict = overrideOnConflict
            self.preserveSource = preserveSource
            self.sourceType = sourceType
            self.targetFormat = targetFormat
            self.targetType = targetType
        }
    }
}

extension Datadog.LogsAttributeRemapper.TargetFormat {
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

extension Datadog.LogsAttributeRemapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsAttributeRemapper {
    public enum TargetFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case string
        case integer
        case double
        case other(String)
    }
}

extension Datadog.LogsAttributeRemapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case attributeRemapper = "attribute-remapper"
    }
}
