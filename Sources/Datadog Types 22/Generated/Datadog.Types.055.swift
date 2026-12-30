public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityDataScannerUpdateAttributes
        public var id: String
        public let type: Datadog.ApplicationSecurityDataScannerUpdateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityDataScannerUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .applicationSecurityDataScanner
        }

        private init(attributes: Datadog.ApplicationSecurityDataScannerUpdateAttributes, id: String, type: Datadog.ApplicationSecurityDataScannerUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityDataScannerUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityDataScannerUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationSecurityDataScanner = "application_security_data_scanner"
    }
}
