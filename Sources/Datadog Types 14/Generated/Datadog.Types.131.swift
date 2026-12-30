public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var filter: Datadog.SensitiveDataScannerFilter?
        public var isEnabled: Bool?
        public var name: String?
        public var productList: [Datadog.SensitiveDataScannerGroupAttributes.ProductList]?
        public var samplings: [Datadog.SensitiveDataScannerSamplings]?

        public init(
            description: String? = nil,
            filter: Datadog.SensitiveDataScannerFilter? = nil,
            isEnabled: Bool? = nil,
            name: String? = nil,
            productList: [Datadog.SensitiveDataScannerGroupAttributes.ProductList]? = nil,
            samplings: [Datadog.SensitiveDataScannerSamplings]? = nil
        ) {
            self.description = description
            self.filter = filter
            self.isEnabled = isEnabled
            self.name = name
            self.productList = productList
            self.samplings = samplings
        }
    }
}

extension Datadog.SensitiveDataScannerGroupAttributes.ProductList {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "logs": .logs
            case "rum": .rum
            case "events": .events
            case "apm": .apm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .logs: "logs"
        case .rum: "rum"
        case .events: "events"
        case .apm: "apm"
        case .other(let value): value
        }
    }
}

extension Datadog.SensitiveDataScannerGroupAttributes {
    public enum ProductList: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case rum
        case events
        case apm
        case other(String)
    }
}
