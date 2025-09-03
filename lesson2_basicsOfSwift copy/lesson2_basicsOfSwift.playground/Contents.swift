import UIKit
import Foundation

//константа
let constant = "constant"

//переменная
var variable = "variable"

//1 типы данных(компилятор может сам определять тип)
let intValue: Int = 1

let floatValue: Float = 2.2//имеет ограничение в виде 8 бит для числа
let doubleValue: Double = 3.3//корректно отображается все
let decimalValue: Decimal = 4.44//???(забей)

let boolValue: Bool = true//(false)

let stringValue: String = "string"
let multiLineString: String = """
1
2
3
"""

let charValueNew: Character = "a" // 1 символ(редкий тип)
let charValueUsual: String = "b"


//Tuple-кортеж
let tuple = (1, 2.2, true, "string")
print("Tuple(кортеж): \n 1: \(tuple.0)\n 2: \(tuple.1)\n 3: \(tuple.2)\n 4: \(tuple.3)\n\n\n")
//print( \(variable) )- интерполяция ^^^

// бинарные Операторы
let result1 = 1 + 2 // равно 3

let result2 = 5 - 3 // равно 2

let result3 = 2 * 3 // равно 6

let result4 = 10.0 / 2.5 // равно 4.0”

// остаток от деления
let reuslt5 = 9 % 4 // равно 1

// унарный минус/плюс
let reuslt6 = -result1

var result7 = 0
result7 += 20
print(result7)


print(1 == 1) // истина, так как 1 равно 1
print(2 != 1) // истина, так как 2 не равно 1
print(2 > 1) // истина, так как 2 больше чем 1
print(1 < 2) // истина, так как 1 меньше 2
print(1 >= 1) // истина, так как 1 больше либо равно 1
print(2 <= 1) // ложь, так как 2 не меньше либо равно 1

// Тернарный оператор

//let contentHeight = 40
//let hasHeader = true
//let rowHeight = contentHeight + (hasHeader ? 50 : 20)
// В развернутом виде
 let contentHeight = 40
 let hasHeader = true
 var rowHeight = 40
 if hasHeader{
     rowHeight = rowHeight + 50
 } else {
     rowHeight = rowHeight + 20
 }




// 2 ТИПЫ КОЛЛЕКЦИЙ

// Массив


var array: [Int] = []

array = [7, 2, 9, 3]

var arrayString/*:Array<String>*/ = ["Раз", "Два", "Три"]

array.append(10)//добавить в конец

array.sort()//сортировать => ПО УМОЛЧАНИЮ=> .sort(<) - от меньшего к большему; ЕЩЕ=> .sort(by : >) - от большего к меньшему;

array.append(contentsOf: [11, 12])//несколько элементов в конец

array.insert(13, at: 3)//добавляем элемент на индекс

array.insert(contentsOf: [132,242,2324], at: 2)//добавляем неск элементов на индекс(первый элемент на этот индекс а остальные на следующие)

print(array.count)//кол-во элементов

array.popLast()

array.remove(at: 0)//удалить по !индексу!

array.removeAll()//удалить !все!

array = [7, 2, 9, 3]

print(array.contains(7))//хранит ли значение 7?(возвращает true/false)

print(array.isEmpty)// пустой ли?(возвращает true/false)



// Множество


var set = Set<Int>([])// var sett:Set<Int> = []

set.insert(1)

print(set.isEmpty)// пустой ли?(возвращает true/false)

print(set.contains(1))//хранит ли значение 1?(возвращает true/false)

set.insert(1)//не обавляет новое значение, так как такое уже есть

print(set.count)//кол-во элементов

set.remove(1)//удалить элемент по !значению!

// операции над множествами
var set2 = Set<Int>([5, 7])
set.union(set2)//объединение над множествами


// СЛОВАРИ (Dictionary)

var dictionary: [Int: String] = [//var dictionary:Dictionary<Int : String> = []
    1: "Раз",
    2: "Два",
    3: "Три"
]

print(dictionary[2])

print(dictionary.keys)//ключи(универсальные)
print(dictionary.values)//значения

dictionary.removeValue(forKey: 2)//убирает значение и ключ 2

dictionary[1] = "Один"
print(dictionary)


// УСЛОВНЫЕ КОНСТРУКЦИИ И КОНСТРУКЦИИ УПРАВЛЕНИЯ

let names = ["Anna", "Alex", "Brian", "Jack"]

for name in names {
    print("Hello, \(name)!")
}
// Hello, Anna!
// Hello, Alex!
// Hello, Brian!
// Hello, Jack!»




// итерация по словарю
let numberOfLegs = ["spider": 8, "ant": 6, "cat": 4]

for (animalName, legCount) in numberOfLegs {
    print("\(animalName)s have \(legCount) legs")
}




// диапозон
for index in 1..<5 {
    print("\(index) умножить на 5 будет \(index * 5)")
}




// Настраиваемый фор
for tickMark in stride(from: 0, to: 60, by: 5) {
    print(tickMark)
}




// while
var square = 0
while square < 4 {
    square += 1
    print(square)
}




// repeat - while
square = 0
repeat {
    square += 1
} while square < 4




// if
var temperature = 9
if temperature <= 12 {
    print ("It's very cold")
}



//case
let someCharacter: Character = "z"
switch someCharacter {
case "a":
    print("The first letter of the alphabet")
    //fallthrough если
case "z":
    print("The last letter of the alphabet")
default:
    print("Some other character")
}




// guard - Ранний выход, !if, как unless в Ruby
//если значение НЕравно, то проходит дальше по коду, если равно, то переходит к else
func divInt(firstValue/*это ярлык, чтобы использовать функцию, извне используется это название, он внутри мы можем использовать 'a'*/ a: Int = 1/*дефолтное значение*/, b: Int) -> Any {

    guard b != 0 else { return 0 }

//    if b == 0 {
//        return 0
//    }

    guard
        b != 0,
        a != 0
    else { return "значения не должны быть равны 0" } // !!! запись специфична кодстайлу банка Открытие => guard (b != 0, a != 0) else { return 0 } - стандартная запись

    return a / b
}

print(divInt(firstValue: 12, b: 3))

print(divInt(firstValue: 10, b: 0))

// void функция
func hello(_ name: String) {
    print(name)
}

// значения по умолчанию
// ярлыки
// опускать значение переменной


// OPTIONAL (либо значение определенного типа, либо null/nil)
let optionalName: String?

optionalName = "Kate"
print(optionalName ?? "no name")

// force unwrapping
optionalName!

// Попробовать убрать значение Kate

// if let
if let name = optionalName {
    print(name)
} else {
    print("Увы нет имени :(")
}

// guard
//guard let name = optionalName else { }
//print(name)

// optional цепочка
//object.optionalName?.append("!")

print(optionalName ?? "Дефолтовое значение")

// функции с optional
func divOpt(a: Int, b: Int) -> Int? {
    guard b != 0 else { return nil }
    return a / b
}

print(divOpt(a: 12, b: 0))


/// Решим задачу

/// Напишите программу, которая выводит на экран числа от 1 до 100. При этом вместо чисел, кратных трем, программа должна выводить слово Fizz, а вместо чисел, кратных пяти — слово Buzz. Если число кратно пятнадцати, то программа должна выводить слово FizzBuzz. При этом необходимо выводить не только слово, но и число.

for i in 1...100{
    print(i)
    if i % 3 == 0 && i % 5 == 0{
        print(" FizzBuzz")
    } else if i % 3 == 0{
        print(" Fizz")
    } else if i % 5 == 0{
        print(" Buzz")
    }
}
