public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Csm.Onboarding {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CoverageAnalysis: CoverageAnalysis.Interface, Sendable {
        public protocol Interface {
            var cloudAccounts: DatadogContracts2.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts { get }
            var hostsAndContainers: DatadogContracts2.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers { get }
            var serverless: DatadogContracts2.V2.Csm.Onboarding.CoverageAnalysis.Serverless { get }
        }
    }
}

extension DatadogContracts2.V2.Csm.Onboarding.CoverageAnalysis: HTTP.Interface {}
