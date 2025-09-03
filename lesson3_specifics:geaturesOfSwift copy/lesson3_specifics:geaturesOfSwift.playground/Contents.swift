import Foundation


//ОПЦИОНАЛЫ
var optonalInt1 : Int?
optonalInt1 = 12

var int1: Int

if optonalInt1 != nil{ //опциональная привязка
    int1 = optonalInt1!
    print(int1)
}

int1 = optonalInt1! // явное/принудитлеьное извлечение

//опциональное сцепление
var dataString1: String!
dataString1 = "01.01.01"

var string2 = dataString1?.isEmpty


//----------------------------------------------------------------------------------------------


//КОРТЕЖИ
let tuple = (4,true,"tuple")//apple не рекомендвет не писать больше 6-7
print(" \n tuple: \n 1:\(tuple.0)\n 2:\(tuple.1)\n 3:\(tuple.2)\n ")

var (tupleFirstElemnt, tupleSecondElemnt, tupleThirdElemnt) = tuple
tupleFirstElemnt
tupleSecondElemnt
tupleThirdElemnt

let tuple2 = (firstElement : 200, secondElement : false, thirdElement : "String")
tuple2.firstElement
tuple2.secondElement
tuple2.thirdElement


//----------------------------------------------------------------------------------------------


func miniCalculator(_ firstElement: Double, _ secondElement: Double, _ mathOperator : String) -> Any{
    switch mathOperator{
    case "*":
        return (firstElement * secondElement)
    case "/":
        return (firstElement / secondElement)
    case "+":
        return (firstElement + secondElement)
    case "-":
        return (firstElement - secondElement)
    default:
        return "данные были введены не полностью или неверно"
    }
    
}








