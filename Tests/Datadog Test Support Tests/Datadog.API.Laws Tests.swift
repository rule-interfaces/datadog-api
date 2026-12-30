import Datadog
import Datadog_Test_Support
import Testing

@Suite struct `Datadog.API.Laws Tests` {}

extension `Datadog.API.Laws Tests` {
    static let calls: [(call: Datadog.API.Call, method: HTTP.Method, target: String)] = [
        (.v1(.monitor(.get(.init(monitorId: 7, .init(withDowntimes: true))))), .get, "/api/v1/monitor/7?with_downtimes=true"),
        (.v2(.team(.get(teamId: "a"))), .get, "/api/v2/team/a"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Datadog.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Datadog.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Datadog.API.Laws.reads(call))
    }
}
