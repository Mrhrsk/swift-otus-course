import Foundation

//ARC(Automatical References Count) basics

class Man {
    let name: String
    
    init(_ name:String){
        self.name = name
        print("\(name) is initialized")
    }
    
    deinit{
        print("\(name) is deinitialized")
    }
}

var ref1:Man?
var ref2:Man?
var ref3:Man?

ref1 = Man("ben")
// output: ben is initialized (first reference appeared)

ref2 = ref1
ref3 = ref1
// ref1 ref2 ref3 have references to the same object

ref1 = nil
ref2 = nil
ref3 = nil
//output: ben is deinitialized (there is no references anymore)



// The problem of strong reference cycles (Проблема циклов сильных ссылок/связей между классами)
//!!!когда переменная класса ссылается на другой класс, а переменная этого класса ссылается на первый класс, то при обнулении ссылок на них из кода, они не сотрутся из памяти, так как до сих ссылаются друг на друга и ARC будет равен 1. Поэтому, для избежания таких проблем импользуют слабые связи, которые ARC не считает (weak или unowned-еще хз что такое unowned).
//unowned это уже unwrapнутый weak. В курсе настоятельно не реккомендуют использовать unowned. Советуют его использовать только если вы уверены что он точно никогда не уйдет из памяти.
class Person{
    let name: String
    var apartment: Apartment?
    
    init(_ name: String){
        self.name = name
    }
    
    deinit {
        print("\(name) освобождается (из памяти)")
    }
}

class Apartment {
    let unit: String
    weak var tenant: Person?// using weak reference
    
    init(_ unit: String){
        self.unit = unit
    }
    
    deinit {
        print("Апартаменты \(unit) освобождаются (из памяти)")
    }
}

var john: Person?
var flat45B: Apartment?

john = Person("john")
flat45B = Apartment("45B")

john!.apartment = flat45B
flat45B!.tenant = john

john = nil
flat45B = nil









