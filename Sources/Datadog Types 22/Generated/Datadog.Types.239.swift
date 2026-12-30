import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOMAttributes: Hashable, Sendable, JSON.Coded {
        @Named("bomFormat")
        public var bomFormat: String
        public var components: [Datadog.SBOMComponent]
        public var dependencies: [Datadog.SBOMComponentDependency]
        public var metadata: Datadog.SBOMMetadata
        @Named("serialNumber")
        public var serialNumber: String
        @Named("specVersion")
        public var specVersion: Datadog.SBOMAttributes.SpecVersion
        public var version: Int64

        public init(
            bomFormat: String,
            components: [Datadog.SBOMComponent],
            dependencies: [Datadog.SBOMComponentDependency],
            metadata: Datadog.SBOMMetadata,
            serialNumber: String,
            specVersion: Datadog.SBOMAttributes.SpecVersion,
            version: Int64
        ) {
            self.bomFormat = bomFormat
            self.components = components
            self.dependencies = dependencies
            self.metadata = metadata
            self.serialNumber = serialNumber
            self.specVersion = specVersion
            self.version = version
        }
    }
}

extension Datadog.SBOMAttributes.SpecVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1.0": ._10
            case "1.1": ._11
            case "1.2": ._12
            case "1.3": ._13
            case "1.4": ._14
            case "1.5": ._15
            case "1.6": ._16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._10: "1.0"
        case ._11: "1.1"
        case ._12: "1.2"
        case ._13: "1.3"
        case ._14: "1.4"
        case ._15: "1.5"
        case ._16: "1.6"
        case .other(let value): value
        }
    }
}

extension Datadog.SBOMAttributes {
    public enum SpecVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _10
        case _11
        case _12
        case _13
        case _14
        case _15
        case _16
        case other(String)
    }
}
