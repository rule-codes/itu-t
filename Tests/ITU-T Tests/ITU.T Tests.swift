import ITU_T
import Testing

@Suite struct `ITU.T Tests` {
    @Test func `ITU.T has no cases, so no value of it can be made`() {
        func absurd(_ value: ITU.T) -> Never {}
        _ = absurd
        #expect(MemoryLayout<ITU.T>.size == 0)
    }

    @Test func `importing ITU-T also imports ITU`() {
        #expect("\(ITU.self)" == "ITU")
    }
}
