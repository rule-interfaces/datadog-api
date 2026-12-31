#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Coder
    import Datadog_Types_1
    import Datadog_Types_8
    import IETF_RFC_3339
    import Testing

    extension Allocations {
        @Test
        func `Summarized span`() throws {
            let moment = try IETF.RFC.`3339`.DateTime("2026-01-01T00:00:00Z")
            let time = Coder::Coder.Text(moment, write: { _ in "2026-01-01T00:00:00Z" })
            Self.record("Datadog.SummarizedSpan.init(children:durationSeconds:endTime:error:hiddenChildSpansCount:meta:metrics:name:parentId:resource:service:spanId:spanKind:startTime:)", expected: 0)
            {
                Benchmark.consume(
                    Datadog.SummarizedSpan(
                        children: [],
                        durationSeconds: 1,
                        endTime: time,
                        error: 0,
                        hiddenChildSpansCount: 0,
                        meta: [:],
                        metrics: [:],
                        name: "request",
                        parentId: 0,
                        resource: "home",
                        service: "web",
                        spanId: 1,
                        spanKind: "server",
                        startTime: time
                    )
                )
            }
        }
    }
#endif
