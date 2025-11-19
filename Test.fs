namespace Test

open NUnit.Framework

[<TestFixture>]
module Tests =
    [<Test>]
    let ohNo () =
        failwith "boo"
        ()
