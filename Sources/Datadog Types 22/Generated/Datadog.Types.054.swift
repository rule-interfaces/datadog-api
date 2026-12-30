public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityDataScannerCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationSecurityDataScannerCreateAttributes
        public let type: Datadog.ApplicationSecurityDataScannerCreateData.TypeValue

        public init(attributes: Datadog.ApplicationSecurityDataScannerCreateAttributes) {
            self.attributes = attributes
            self.type = .applicationSecurityDataScanner
        }

        private init(attributes: Datadog.ApplicationSecurityDataScannerCreateAttributes, type: Datadog.ApplicationSecurityDataScannerCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ApplicationSecurityDataScannerCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationSecurityDataScannerCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationSecurityDataScanner = "application_security_data_scanner"
    }
}
