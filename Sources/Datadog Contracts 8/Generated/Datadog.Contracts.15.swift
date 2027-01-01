public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts8.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelLabApi: ModelLabApi.Interface, Sendable {
        public protocol Interface {
            var artifacts: DatadogContracts8.V2.ModelLabApi.Artifacts { get }
            var facetKeys: DatadogContracts8.V2.ModelLabApi.FacetKeys { get }
            var facetValues: DatadogContracts8.V2.ModelLabApi.FacetValues { get }
            var projectFacetKeys: DatadogContracts8.V2.ModelLabApi.ProjectFacetKeys { get }
            var projectFacetValues: DatadogContracts8.V2.ModelLabApi.ProjectFacetValues { get }
            var projects: DatadogContracts8.V2.ModelLabApi.Projects { get }
            var runs: DatadogContracts8.V2.ModelLabApi.Runs { get }
        }
    }
}

extension DatadogContracts8.V2.ModelLabApi: HTTP.Interface {}
