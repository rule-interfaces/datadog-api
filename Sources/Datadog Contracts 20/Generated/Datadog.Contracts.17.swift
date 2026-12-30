public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts20.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiMultistep: ApiMultistep.Interface, Sendable {
        public protocol Interface {
            var subtests: DatadogContracts20.V2.Synthetics.ApiMultistep.Subtests { get }
        }
    }
}

extension DatadogContracts20.V2.Synthetics.ApiMultistep: HTTP.Interface {}
