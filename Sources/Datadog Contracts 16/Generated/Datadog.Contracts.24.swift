public import Datadog_Types
public import Datadog_Types_6
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prodlytics: Prodlytics.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts16.V2.Prodlytics.Request.Create) async throws(Datadog.Failure) -> JSON
        }
    }
}

extension DatadogContracts16.V2.Prodlytics: HTTP.Interface {}

extension DatadogContracts16.V2.Prodlytics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/prodlytics"
        HTTP.Body.json(DatadogContracts16.V2.Prodlytics.Request.Create.self)
    }
}

extension DatadogContracts16.V2.Prodlytics {
    public enum Request {}
}

extension DatadogContracts16.V2.Prodlytics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var application: Datadog.ProductAnalyticsServerSideEventItemApplication
        public var event: Datadog.ProductAnalyticsServerSideEventItemEvent
        public let type: DatadogContracts16.V2.Prodlytics.Request.Create.TypeValue
        public var account: Datadog.ProductAnalyticsServerSideEventItemAccount?
        public var session: Datadog.ProductAnalyticsServerSideEventItemSession?
        public var usr: Datadog.ProductAnalyticsServerSideEventItemUsr?

        public init(
            application: Datadog.ProductAnalyticsServerSideEventItemApplication,
            event: Datadog.ProductAnalyticsServerSideEventItemEvent,
            account: Datadog.ProductAnalyticsServerSideEventItemAccount? = nil,
            session: Datadog.ProductAnalyticsServerSideEventItemSession? = nil,
            usr: Datadog.ProductAnalyticsServerSideEventItemUsr? = nil
        ) {
            self.application = application
            self.event = event
            self.account = account
            self.session = session
            self.usr = usr
            self.type = .server
        }

        private init(
            application: Datadog.ProductAnalyticsServerSideEventItemApplication,
            event: Datadog.ProductAnalyticsServerSideEventItemEvent,
            type: DatadogContracts16.V2.Prodlytics.Request.Create.TypeValue,
            account: Datadog.ProductAnalyticsServerSideEventItemAccount?,
            session: Datadog.ProductAnalyticsServerSideEventItemSession?,
            usr: Datadog.ProductAnalyticsServerSideEventItemUsr?
        ) {
            self.application = application
            self.event = event
            self.type = type
            self.account = account
            self.session = session
            self.usr = usr
        }
    }
}

extension DatadogContracts16.V2.Prodlytics.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension DatadogContracts16.V2.Prodlytics.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case server
    }
}
