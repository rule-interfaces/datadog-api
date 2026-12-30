public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerSamplings: Hashable, Sendable, JSON.Coded {
        public var product: Datadog.SensitiveDataScannerSamplings.Product?
        public var rate: Double?

        public init(product: Datadog.SensitiveDataScannerSamplings.Product? = nil, rate: Double? = nil) {
            self.product = product
            self.rate = rate
        }
    }
}

extension Datadog.SensitiveDataScannerSamplings.Product {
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

extension Datadog.SensitiveDataScannerSamplings {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case logs
        case rum
        case events
        case apm
        case other(String)
    }
}
