public import Datadog

extension Datadog.API {
    public enum Laws {}
}

extension Datadog.API.Laws {
    public static func reads(_ call: Datadog.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Datadog.API.router)
    }
}
