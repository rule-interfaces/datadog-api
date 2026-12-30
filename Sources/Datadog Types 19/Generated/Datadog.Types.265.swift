import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOMComponent: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.SBOMComponent.TypeValue
        public var version: String
        @Named("bom-ref")
        public var bomRef: String?
        public var licenses: [Datadog.SBOMComponentLicense]?
        public var properties: [Datadog.SBOMComponentProperty]?
        public var purl: String?
        public var supplier: Datadog.SBOMComponentSupplier?

        public init(
            name: String,
            type: Datadog.SBOMComponent.TypeValue,
            version: String,
            bomRef: String? = nil,
            licenses: [Datadog.SBOMComponentLicense]? = nil,
            properties: [Datadog.SBOMComponentProperty]? = nil,
            purl: String? = nil,
            supplier: Datadog.SBOMComponentSupplier? = nil
        ) {
            self.name = name
            self.type = type
            self.version = version
            self.bomRef = bomRef
            self.licenses = licenses
            self.properties = properties
            self.purl = purl
            self.supplier = supplier
        }
    }
}

extension Datadog.SBOMComponent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "container": .container
            case "data": .data
            case "device": .device
            case "device-driver": .deviceDriver
            case "file": .file
            case "firmware": .firmware
            case "framework": .framework
            case "library": .library
            case "machine-learning-model": .machineLearningModel
            case "operating-system": .operatingSystem
            case "platform": .platform
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .container: "container"
        case .data: "data"
        case .device: "device"
        case .deviceDriver: "device-driver"
        case .file: "file"
        case .firmware: "firmware"
        case .framework: "framework"
        case .library: "library"
        case .machineLearningModel: "machine-learning-model"
        case .operatingSystem: "operating-system"
        case .platform: "platform"
        case .other(let value): value
        }
    }
}

extension Datadog.SBOMComponent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case container
        case data
        case device
        case deviceDriver
        case file
        case firmware
        case framework
        case library
        case machineLearningModel
        case operatingSystem
        case platform
        case other(String)
    }
}
