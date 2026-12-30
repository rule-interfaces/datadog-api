public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts19.V2.SensitiveDataScanner.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StandardPatterns: StandardPatterns.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.SensitiveDataScannerStandardPatternsResponseData
        }
    }
}

extension DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns: HTTP.Interface {}

extension DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/sensitive-data-scanner/config/standard-patterns"
    }
}
