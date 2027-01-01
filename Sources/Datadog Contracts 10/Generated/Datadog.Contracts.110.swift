public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var applicationSecurity: DatadogContracts10.V2.Security.ApplicationSecurity { get }
            var asm: DatadogContracts10.V2.Security.Asm { get }
            var codeSecurity: DatadogContracts10.V2.Security.CodeSecurity { get }
            var findings: DatadogContracts10.V2.Security.Findings { get }
            var ownership: DatadogContracts10.V2.Security.Ownership { get }
            var remediationGroups: DatadogContracts10.V2.Security.RemediationGroups { get }
            var sboms: DatadogContracts10.V2.Security.Sboms { get }
            var scannedAssetsMetadata: DatadogContracts10.V2.Security.ScannedAssetsMetadata { get }
            var siem: DatadogContracts10.V2.Security.Siem { get }
            var signals: DatadogContracts10.V2.Security.Signals { get }
            var threatIntel: DatadogContracts10.V2.Security.ThreatIntel { get }
            var vulnerabilities: DatadogContracts10.V2.Security.Vulnerabilities { get }
            var vulnerableAssets: DatadogContracts10.V2.Security.VulnerableAssets { get }
        }
    }
}

extension DatadogContracts10.V2.Security: HTTP.Interface {}
