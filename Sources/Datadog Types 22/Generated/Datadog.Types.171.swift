public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityDataScannerAttributes
        public var id: String
        public let type: Datadog.ApplicationSecurityDataScannerData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityDataScannerAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .applicationSecurityDataScanner
        }

        private init(attributes: Datadog.ApplicationSecurityDataScannerAttributes, id: String, type: Datadog.ApplicationSecurityDataScannerData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityDataScannerData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityDataScannerData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationSecurityDataScanner = "application_security_data_scanner"
    }
}
