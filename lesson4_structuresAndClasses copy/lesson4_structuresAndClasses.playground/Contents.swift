import Foundation
import UIKit //UIKit является модулем, все его переменные и функции имеют область видимости internal

///////////////////////////////////БАЗА////////////////////////////////////////////
struct StudentStruct{
    
    var age: Int = 0
    var firstName: String = "none"

    init(age : Int, firstName: String) { //- структуры создают такой инициализатор автоматически
        self.age = age
        self.firstName = firstName
    }

    
    func greeting() {
        print("Hi! My name is \(firstName), I am \(age) year old")
    }

}


var student1 = StudentStruct(age: 48, firstName: "natali")
var student2 = student1 // структуры копируют и передают данные, которые в последствии будут независимы друг от друга (изменяя что то в student1 изменения не проявятся в student4, и наоборот)




class StudentClass {

    var age: Int
    var firstName: String
    
    init(age : Int, firstName: String) {//- нужно создавать инициализатор класса самостоятельно
        self.age = age
        self.firstName = firstName
    }

    func greeting() {
        print("Hi! My name is \(firstName), I am \(age) year old")
    }
    
    
    
}


let student3 = StudentClass(age: 48, firstName: "natali")
let student4 = student3 // классы передают ссылку на данные о созданном экземпляре класса, и в последствии они будут зависимы друг от друга (изменяя что то в student3 изменения проявятся в student4, и наоборот)

student4.firstName = "azamat"// с классами можно МЕНЯТЬ данные даже в константах но нельзя СОЗДАВАТЬ/ВПИСАТЬ новые классы: let student4 = StudentClass(age: 48, firstName: "natali")



///////////////////////////////////////////////////фичи относящиеся к обоим//////////////////////////////////////////

class GeneralFeatures {
    
    //Static переменные и функции - они относятся к функциональности самого класса/структуры, а не экземпляров
    //Их нужно вызывать используя имя самого класса/структуры: FeatureExamples.count; FeatureExamples.staticFunction_PrintSalam
    static var salamCount = 0
    
    static func staticFunction_PrintSalam(){
        print("Assalau mualeykum!")
        salamCount += 1
    }
    
    //countable property
    init(firstName: String?, lastName: String?){
        self.firstName = firstName
        self.lastName = lastName
        firstNameWillsetDidset = nil
    }
    var firstName: String?
    var lastName: String? // это stored property так как хранят значения
    
    var fullNameComputable: String { // это вычисляемое свойство так как оно в себе ничего не хранит (вычисляется по ходу)
        return "\(firstName ?? "none") \(lastName ?? "nil" )"
    }
    
    //get set
    var fullNameGetSet:  String { // это свойство get set(также вычисляемое)
        get {//---get служит для исчисления(получения) значения(*наверно зачастую по ходу кода)
            return "\(firstName ?? "none") \(lastName ?? "nil" )"
        }
        set {//---set служит для установки значения(например что бы менять значение)
            let nameParts = newValue.split(separator: " ") //*newValue - автоматически созданная "переменная" (от get/set), но можно создать свою написав имя в круглых скобках рядом с set: * set(anoterNewProperty) {} *
            guard nameParts.count == 2 else {
                return print("fullname is incorrect")
            }
            firstName = String(nameParts[0])
            lastName = String(nameParts[1])
            //self = GeneralFeatures(firstName: String(nameParts[0]), lastName: String(nameParts[1])) --- так можно сделать в структурах, но классы что то ругаются
        }
    }

    //lazy properties
    init(lazyProperty: String){
        self.lazyProperty = lazyProperty
    }
    lazy var lazyProperty = "heavy propertyyy"//lazy properties - инициализируются только когда впервые вызывыаются.(*Ленивые свойства полезны, когда исходное значение свойства зависит от внешних факторов, значения которых неизвестны до окончания инициализации. Так же ленивые свойства полезны, когда начальное значение требует комплексных настроек или сложных вычислений, которые не должны быть проведены до того момента, пока они не понадобятся.)
    
    //willset/didset
    
    init(_ f: String){
        firstNameWillsetDidset = f
    }
    
    var firstNameWillsetDidset: String? {//*вроде
        willSet{//willSet вызывается прямо перед сохранением значения
            print("текущее значение:\(firstNameWillsetDidset ?? "nil"), будущее:\(newValue ?? "nil")")
        }
        didSet{//didSet вызывается сразу после сохранения значения
            print("старое значение:\(oldValue ?? "nil"), будущее(текущее):\(firstNameWillsetDidset ?? "nil")")
        }
    }
    
}
//static properties or methods
GeneralFeatures.salamCount
GeneralFeatures.staticFunction_PrintSalam()
GeneralFeatures.salamCount

//countable properties
let firstTestObject = GeneralFeatures(firstName: "Азамат", lastName: "Азаматыч")
firstTestObject.fullNameComputable

//get/set
let secondTestObject = GeneralFeatures(firstName: "анна", lastName: "анновна")
secondTestObject.fullNameGetSet = "петя пупкин"
secondTestObject.firstName
secondTestObject.lastName
secondTestObject.fullNameComputable

//lazy properties


//willset/didset
let forthTestObject = GeneralFeatures("none")
forthTestObject.firstNameWillsetDidset = "Камила"
////////////////////////////////////фичи относящиеся только к структурам (и перечислениям enum)//////////////////////



struct StructFeatures{
    var count: Int = 0
    mutating func increaseCount(){ // mutating позволяет менять значения свойств или методов у структур из методов этой же структуры (хотя они без этого слова этого сделать не могут)
        self = StructFeatures(count: count + 1)
        //count += 1 -тоже самое |
    }
  /*  пример использования mutating и self
    let x: Int
    let y: Int
    mutating func moveRight(){
        self = StructFeatures(x: x + 1, y: y)
        //x += 1 --- работать не будет так как х-константа
    }  */
    
    
    
}



///////////////////////////////////////////////фичи относящиеся только к классам//////////////////////////////////
class ClassFeatures{
    init(){
        
    }
    
//    deinit{ //объект уничтожается
//        print("object deinited")
//    }
}



 
///////////////////////////////////////////////Наследование у классов/////////////////////////////////////////////

class Human{
    var height: Double
    var weight: Double
    var age: Int
    var sex: String?
    var isAsleep : Bool = false
    
    init(height: Double, weight: Double, age: Int, sex: String?){
        self.height = height
        self.weight = weight
        self.age = age
        self.sex = sex
    }
    
    func wakeUp(){
        isAsleep = false
    }
    
    func fallAsleep(){
        isAsleep = true
    }
}

class Person: Human {
    var name: String?
    var address: String?
    var email: String?
    var phoneNumber: Int?
    
    override func wakeUp(){
        print("blyat huli budish")// override - изменение функционала функции родительского класса
        super.wakeUp()//super - обращение к родительскому классу
    }
    
    override func fallAsleep(){
        print("oo nakonets-to spat")
        super.fallAsleep()
    }
}

let man = Human(height: 180, weight: 80, age: 30, sex: "male")
man.isAsleep
man.fallAsleep()
man.isAsleep
man.wakeUp()
man.isAsleep


let miras = Person(height: 178, weight: 77, age: 15, sex: "male")
miras.isAsleep
miras.fallAsleep()
miras.isAsleep
miras.wakeUp()
miras.isAsleep


//////////////////////////////////////////////////Области видимости//////////////////////////////////////////////

//open/public - открытый для всех
// internal - видны только в модулях (UIKit, Foundation)
// fileprivate - видны в файлах
// private - видны только в отделении типа(класса)I


