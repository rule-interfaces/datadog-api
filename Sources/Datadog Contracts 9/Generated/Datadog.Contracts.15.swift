public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts9.V2.Fleet.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Upgrade: Upgrade.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts9.V2.Fleet.Deployments.Upgrade.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.FleetDeploymentV2CreateResponse
        }
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Upgrade: HTTP.Interface {}

extension DatadogContracts9.V2.Fleet.Deployments.Upgrade.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/fleet/deployments/upgrade"
        HTTP.Body.json(DatadogContracts9.V2.Fleet.Deployments.Upgrade.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Upgrade {
    public enum RequestValues {}
}

extension DatadogContracts9.V2.Fleet.Deployments.Upgrade.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentPackageUpgradeV2Create

        public init(data: Datadog.FleetDeploymentPackageUpgradeV2Create) {
            self.data = data
        }
    }
}
