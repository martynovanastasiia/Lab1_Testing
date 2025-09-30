-- Додавання
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('AddSimple', '1+2', '3');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('AddLargeNumbers', '123+456', '579');

-- Віднімання
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('SubSimple', '5-3', '2');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('SubNegative', '3-7', '-4');

-- Множення
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('MultSimple', '4*5', '20');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('MultWithZero', '9*0', '0');

-- Ділення
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('DivSimple', '8/2', '4');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('DivRemainder', '7/3', '2'); 

-- Остача від ділення
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('Modulus', '10%3', '1');

-- Абсолютне значення
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('AbsPositive', 'p5', '5');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('AbsNegative', 'p-8', '8');

-- Модуль із префіксом m (наприклад, для від’ємного значення)
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('IAbsNegative', 'm-15', '15');

-- Комбіновані операції
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('Combo1', '2+3*4', '14');

INSERT INTO TestData (TestName, Expression, Result)
VALUES ('Combo2', '(8-3)*2', '10');

-- Тест на нуль у діленні (очікуємо повідомлення про помилку)
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('DivByZero', '5/0', '&DIV_BY_ZERO');

-- Тест на довгий вираз
INSERT INTO TestData (TestName, Expression, Result)
VALUES ('LongExpression', '1+2+3+4+5', '15');
