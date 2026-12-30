public import Datadog_Contracts_1
public import Datadog_Contracts_2
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts25.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Security: Security.Interface, Sendable {
        public protocol Interface {
            var applicationSecurity: DatadogContracts1.V2.Security.ApplicationSecurity { get }
            var asm: DatadogContracts1.V2.Security.Asm { get }
            var codeSecurity: DatadogContracts1.V2.Security.CodeSecurity { get }
            var findings: DatadogContracts1.V2.Security.Findings { get }
            var ownership: DatadogContracts1.V2.Security.Ownership { get }
            var remediationGroups: DatadogContracts1.V2.Security.RemediationGroups { get }
            var sboms: DatadogContracts1.V2.Security.Sboms { get }
            var scannedAssetsMetadata: DatadogContracts1.V2.Security.ScannedAssetsMetadata { get }
            var siem: DatadogContracts1.V2.Security.Siem { get }
            var signals: DatadogContracts1.V2.Security.Signals { get }
            var threatIntel: DatadogContracts1.V2.Security.ThreatIntel { get }
            var vulnerabilities: DatadogContracts1.V2.Security.Vulnerabilities { get }
            var vulnerableAssets: DatadogContracts2.V2.Security.VulnerableAssets { get }
        }
    }
}

extension DatadogContracts25.V2.Security: HTTP.Interface {}

extension DatadogContracts25.V2.Security {
    public typealias ApplicationSecurity = DatadogContracts1.V2.Security.ApplicationSecurity
}

extension DatadogContracts25.V2.Security {
    public typealias Asm = DatadogContracts1.V2.Security.Asm
}

extension DatadogContracts25.V2.Security {
    public typealias CodeSecurity = DatadogContracts1.V2.Security.CodeSecurity
}

extension DatadogContracts25.V2.Security {
    public typealias Findings = DatadogContracts1.V2.Security.Findings
}

extension DatadogContracts25.V2.Security {
    public typealias Ownership = DatadogContracts1.V2.Security.Ownership
}

extension DatadogContracts25.V2.Security {
    public typealias RemediationGroups = DatadogContracts1.V2.Security.RemediationGroups
}

extension DatadogContracts25.V2.Security {
    public typealias Sboms = DatadogContracts1.V2.Security.Sboms
}

extension DatadogContracts25.V2.Security {
    public typealias ScannedAssetsMetadata = DatadogContracts1.V2.Security.ScannedAssetsMetadata
}

extension DatadogContracts25.V2.Security {
    public typealias Siem = DatadogContracts1.V2.Security.Siem
}

extension DatadogContracts25.V2.Security {
    public typealias Signals = DatadogContracts1.V2.Security.Signals
}

extension DatadogContracts25.V2.Security {
    public typealias ThreatIntel = DatadogContracts1.V2.Security.ThreatIntel
}

extension DatadogContracts25.V2.Security {
    public typealias Vulnerabilities = DatadogContracts1.V2.Security.Vulnerabilities
}

extension DatadogContracts25.V2.Security {
    public typealias VulnerableAssets = DatadogContracts2.V2.Security.VulnerableAssets
}
