public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts.API.Unstable.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schedules: Schedules.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts.API.Unstable.Fleet.Schedules.Request.Create) async throws(Datadog.Failure) -> Datadog.FleetScheduleResponse
            func update(id: String, _ request: DatadogContracts.API.Unstable.Fleet.Schedules.Request.Update) async throws(Datadog.Failure) -> Datadog.FleetScheduleResponse
            func delete(id: String) async throws(Datadog.Failure)
            func trigger(id: String) async throws(Datadog.Failure) -> Datadog.FleetDeploymentResponse
        }
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules: HTTP.Interface {}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/unstable/fleet/schedules"
        HTTP.Body.json(DatadogContracts.API.Unstable.Fleet.Schedules.Request.Create.self)
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/unstable/fleet/schedules"
        \.id
        HTTP.Body.json(DatadogContracts.API.Unstable.Fleet.Schedules.Request.Update.self)
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/unstable/fleet/schedules"
        \.id
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Trigger: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/unstable/fleet/schedules"
        \.id
        "trigger"
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules {
    public enum Request {}
}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetScheduleCreate

        public init(data: Datadog.FleetScheduleCreate) {
            self.data = data
        }
    }
}

extension DatadogContracts.API.Unstable.Fleet.Schedules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FleetSchedulePatch

        public init(data: Datadog.FleetSchedulePatch) {
            self.data = data
        }
    }
}
