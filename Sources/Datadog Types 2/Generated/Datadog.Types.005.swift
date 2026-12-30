import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CycloneDXComponent: Hashable, Sendable, JSON.Coded {
        @Named("bom-ref")
        public var bomRef: String
        public var name: String
        public var type: Datadog.CycloneDXComponent.TypeValue
        public var version: String
        public var purl: String?

        public init(bomRef: String, name: String, type: Datadog.CycloneDXComponent.TypeValue, version: String, purl: String? = nil) {
            self.bomRef = bomRef
            self.name = name
            self.type = type
            self.version = version
            self.purl = purl
        }
    }
}

extension Datadog.CycloneDXComponent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "library": .library
            case "application": .application
            case "operating-system": .operatingSystem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .library: "library"
        case .application: "application"
        case .operatingSystem: "operating-system"
        case .other(let value): value
        }
    }
}

extension Datadog.CycloneDXComponent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case library
        case application
        case operatingSystem
        case other(String)
    }
}
