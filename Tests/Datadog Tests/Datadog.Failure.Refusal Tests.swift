import Byte
import Datadog
import HTTP
import HTTP_Router
import Testing

@Suite struct `Datadog.Failure.Refusal Tests` {}

extension `Datadog.Failure.Refusal Tests` {
    static let replies: [(body: String, explanations: [Datadog.Failure.Explanation])] = [
        (#"{"errors":["Bad Request"]}"#, [.init(detail: "Bad Request")]),
        (
            #"{"errors":[{"status":"400","code":"invalid_request","title":"Bad Request","detail":"No name.","source":{"pointer":"/data"}}]}"#,
            [.init(status: "400", code: "invalid_request", title: "Bad Request", detail: "No name.", source: .init(pointer: "/data"))]
        ),
        (#"{"code":0,"message":"Your browser sent an invalid request."}"#, [.init(code: "0", detail: "Your browser sent an invalid request.")]),
        ("<html></html>", []),
        ("", []),
    ]

    @Test(arguments: replies)
    func `a refusal keeps the status and each error Datadog gives, as text or as an object`(
        body: String,
        explanations: [Datadog.Failure.Explanation]
    ) async {
        let datadog = Datadog.Path(
            Datadog.API(sending: { _ in
                HTTP.Router.Response(status: .badRequest, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
        await #expect(throws: Datadog.Failure.refused(.badRequest, explanations)) {
            _ = try await datadog.v2.team("a").get()
        }
    }
}
