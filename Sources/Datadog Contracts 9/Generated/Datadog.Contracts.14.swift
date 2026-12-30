public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts9.V2.Fleet.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configure: Configure.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts9.V2.Fleet.Deployments.Configure.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply>
        }
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure: HTTP.Interface {}

extension DatadogContracts9.V2.Fleet.Deployments.Configure.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/fleet/deployments/configure"
        HTTP.Body.json(DatadogContracts9.V2.Fleet.Deployments.Configure.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply>>, Datadog.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply.coder), or: Datadog.Failure.refusal)
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure {
    public enum RequestValues {}
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetDeploymentConfigureV2Create

        public init(data: Datadog.FleetDeploymentConfigureV2Create) {
            self.data = data
        }
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure {
    public enum Reply {}
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure.Reply {
    public enum CallAsFunctionReply: Hashable, Sendable {
        case ok(Datadog.FleetDeploymentConfigureV2DryRunResponse)
        case created(Datadog.FleetDeploymentV2CreateResponse)
    }
}

extension DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply {
    static var coder: HTTP.Reply.Cases<DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Datadog.FleetDeploymentConfigureV2DryRunResponse.coder).parse(&reply))
                case 201: .created(try HTTP.Reply.JSON(Datadog.FleetDeploymentV2CreateResponse.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Datadog.FleetDeploymentConfigureV2DryRunResponse.coder).serialize(value, into: &reply)
                case (.created(let value), 201): try HTTP.Reply.JSON(Datadog.FleetDeploymentV2CreateResponse.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
