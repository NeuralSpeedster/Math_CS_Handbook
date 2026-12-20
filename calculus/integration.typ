#import "../util.typ": *

== Интегрирование

Первообразная и определённый интеграл --- два лица одной операции: дифференцирование и интегрирование взаимно обратны (Ньютон---Лейбниц). Ниже собраны рабочие приёмы --- таблица, замена переменной, интегрирование по частям, симметрия, дифференцирование по параметру и вычеты, --- а также олимпиадные трюки, позволяющие считать интегралы без длинных выкладок.

=== Первообразная, таблица и формула Ньютона---Лейбница

_Определение._ Функция $F$ называется *первообразной* $f$ на промежутке $I$, если $F'(x) = f(x)$ для всех $x in I$. Множество всех первообразных $f$ --- это $F + C$ (разность двух первообразных имеет нулевую производную, значит, постоянна на промежутке). Неопределённый интеграл обозначается
$
  integral f(x) d x = F(x) + C.
$
_Таблица основных интегралов._
$
  integral x^alpha d x = frac(x^(alpha + 1), alpha + 1) + C space (alpha != -1), quad integral frac(d x, x) = ln abs(x) + C, quad integral e^x d x = e^x + C, quad integral a^x d x = frac(a^x, ln a) + C,
$
$
  integral sin x d x = -cos x + C, quad integral cos x d x = sin x + C, quad integral frac(d x, 1 + x^2) = arctan x + C, quad integral frac(d x, sqrt(1 - x^2)) = arcsin x + C,
$
$
  integral frac(d x, cos^2 x) = tan x + C, quad integral frac(d x, sin^2 x) = -cot x + C, quad integral frac(d x, x^2 - a^2) = frac(1, 2a) ln abs((x - a)/(x + a)) + C.
$
_Формула Ньютона---Лейбница._ Если $f$ непрерывна на $[a, b]$ и $F$ --- её первообразная, то
$
  integral_a^b f(x) d x = F(b) - F(a).
$
Она следует из теоремы Лагранжа, применённой к функции $Phi(x) = integral_a^x f(t) d t$: $Phi' = f$, поэтому $Phi - F = "const"$.

_Линейная замена._ $integral f(alpha x + beta) d x = frac(1, alpha) F(alpha x + beta) + C$; для определённого интеграла $integral_a^b f(alpha x + beta) d x = frac(1, alpha) integral_(alpha a + beta)^(alpha b + beta) f(u) d u$.

_Интегрирование по частям._ Из правила производной произведения $(u v)' = u' v + u v'$:
$
  integral u d v = u v - integral v d u, quad integral_a^b u v' d x = [u v]_a^b - integral_a^b u' v d x.
$
Оно применяется, когда производная одного множителя проще его самого: $integral x e^x d x$, $integral ln x d x$, $integral x sin x d x$, $integral arctan x d x$.

_Замена переменной (подстановка)._ Если $x = phi(t)$ --- гладкая монотонная функция на отрезке, то
$
  integral_a^b f(x) d x = integral_(phi^(-1)(a))^(phi^(-1)(b)) f(phi(t)) phi'(t) d t.
$
Независимо от вида подстановки, нужно помнить о смене пределов и о знаке производной при обратной замене.

_Примеры._ $integral_0^1 x e^x d x = [(x - 1) e^x]_0^1 = 1$ (по частям с $u = x$, $d v = e^x d x$). $integral_0^(pi/2) sin^3 x d x = integral_0^(pi/2) (1 - cos^2 x) sin x d x = [-(cos x) + frac(cos^3 x, 3)]_0^(pi/2) = 2\/3$ (замена $u = cos x$). $integral_0^1 frac(x, 1 + x^2) d x = frac(1,2) ln 2$.

Далее считаем, что функции интегрируемы на рассматриваемых отрезках.

=== Полезные тождества

+ Если $f$ нечётна, то $forall a > 0: limits(integral)_(-a)^(a)  f(x) d x = 0$

+ Если $f$ чётна, то $forall a > 0: limits(integral)_(-a)^(a)  f(x) d x = 2 limits(integral)_0^(a)  f(x) d x$

+ *Теорема о среднем:* пусть $a < b$. Тогда $exists c in (a, b):$
    $
      f(c) = 1/(b-a) int_a^b f(x) d x
    $
  (очевидно следует из теоремы Лагранжа)

+ *Подстановка:* $limits(int)_a^b f (x) d x = limits(int)_a^b f(a + b - x) d x$.


+ *Дифференцирование по параметру:* Пусть интеграл зависит от параметра $alpha$, и пределы интегрирования также являются функциями от $alpha$:
  $
    d/(d alpha) limits(integral)_(phi(alpha))^(psi(alpha)) f(x; alpha) d x = f(psi(alpha); alpha) dot psi'(alpha) - f(phi(alpha); alpha) dot phi'(alpha) 
    + \
    
    + limits(integral)_(phi(alpha))^(psi(alpha)) frac(partial f, partial alpha)  d x
  $

+ *Интеграл Фруллани:* 
  Если существуют конечные пределы $f(0)$ и $f(oo)$, то:
  $
    limits(integral)_0^(oo) frac(f(a x) - f(b x), x) d x = (f(oo) - f(0)) ln(a/b)
  $
 

=== Олимпиадные приёмы

+ *Симметрия.* Если $f$ нечётна, то $integral_(-a)^a f = 0$; если чётна, $integral_(-a)^a f = 2 integral_0^a f$. Более общо: для функции с периодом $T$ интеграл по любому отрезку длины $T$ одинаков; если $f(a - x) = f(x)$, то $integral_0^a f(x) d x = 2 integral_0^(a\/2) f(x) d x$.
+ *Королевская подстановка $x -> a + b - x$:* $integral_a^b f(x) d x = integral_a^b f(a + b - x) d x$ (частный случай линейной замены). Складывая эти равенства, получаем
  $
    integral_a^b f(x) d x = frac(1,2) integral_a^b (f(x) + f(a + b - x)) d x,
  $
  что упрощает многие интегралы с тригонометрией.
+ *Периодичность и сдвиги.* $integral_0^(2 pi) f(sin x, cos x) d x$: если функция зависит только от $sin^2, cos^2$ или $sin cos$, удобно сдвигать интервал на $pi/2$ и усреднять.
+ *Дифференцирование по параметру.* Если $integral_a^b f(x, alpha) d x$ сходится равномерно по $alpha$ и $f_alpha$ непрерывна, то производная по параметру вносится под знак интеграла; это позволяет вычислять интегралы вида $integral_0^1 frac(x^alpha - 1, ln x) d x$ или $integral_0^oo e^(-t x) sin x\/x d x$.
+ *Трюк с возвращением интеграла.* Для $I = integral_0^(pi\/2) frac(sin x, sin x + cos x) d x$ подстановка $x -> pi\/2 - x$ даёт $I = integral_0^(pi\/2) frac(cos x, sin x + cos x) d x$, откуда $2 I = integral_0^(pi\/2) 1 d x = pi\/2$ и $I = pi\/4$.

_Задача 1._ Вычислить $I = integral_0^(pi\/2) frac(sin x, sin x + cos x) d x$.
_Решение._ $square$ Сделаем замену $x = pi\/2 - t$: $sin x = cos t$, $cos x = sin t$, $d x = -d t$, пределы меняются местами, и
$
  I = integral_0^(pi\/2) frac(cos t, cos t + sin t) d t.
$
Складывая с исходным выражением: $2 I = integral_0^(pi\/2) frac(sin x + cos x, sin x + cos x) d x = pi\/2$, то есть $I = pi\/4$. $square.filled$

_Задача 2._ Вычислить $integral_0^pi frac(x sin x, 1 + cos^2 x) d x$.
_Решение._ $square$ Подстановка $x -> pi - x$ даёт
$
  I = integral_0^pi frac((pi - x) sin x, 1 + cos^2 x) d x = pi integral_0^pi frac(sin x, 1 + cos^2 x) d x - I,
$
откуда
$
  I = frac(pi, 2) integral_0^pi frac(sin x, 1 + cos^2 x) d x.
$
Замена $u = cos x$, $d u = -sin x d x$: $integral_0^pi frac(sin x, 1 + cos^2 x) d x = integral_(-1)^1 frac(d u, 1 + u^2) = 2 arctan 1 = pi\/2$. Значит, $I = frac(pi, 2) dot frac(pi, 2) = frac(pi^2, 4)$. $square.filled$

_Задача 3 (интеграл Гаусса)._ Показать, что $integral_(-oo)^(+oo) e^(-x^2) d x = sqrt(pi)$.
_Решение._ $square$ Обозначим интеграл через $I$. Тогда
$
  I^2 = integral_(-oo)^(+oo) integral_(-oo)^(+oo) e^(-(x^2 + y^2)) d x d y = integral_0^(2 pi) integral_0^(+oo) e^(-r^2) r d r d phi = 2 pi dot frac(1,2) = pi,
$
где использованы полярные координаты и $I > 0$, поэтому $I = sqrt(pi)$. $square.filled$

_Задача 4 (дробно-линейная подстановка)._ Вычислить $integral_0^1 frac(x^2 + 1, x^4 + 1) d x$.
_Решение._ $square$ Разделим числитель и знаменатель на $x^2$:
$
  integral_0^1 frac(x^2 + 1, x^4 + 1) d x = integral_0^1 frac(1 + 1\/x^2, x^2 + 1\/x^2) d x.
$
Положив $u = x - 1\/x$, получаем $d u = (1 + 1\/x^2) d x$, $x^2 + 1\/x^2 = u^2 + 2$; при $x -> 0+$ имеем $u -> -oo$, при $x=1$: $u = 0$. Значит,
$
  integral_0^1 frac(x^2 + 1, x^4 + 1) d x = integral_(-oo)^0 frac(d u, u^2 + 2) = frac(1, sqrt(2)) [arctan frac(u, sqrt(2))]_(-oo)^0 = frac(pi, 2 sqrt(2)).
$
$square.filled$

_Задача 5 (интеграл Фруллани)._ При $a, b > 0$ и достаточно хорошей $f$ с конечными пределами $f(0)$, $f(oo)$ доказать
$
  integral_0^(+oo) frac(f(a x) - f(b x), x) d x = (f(oo) - f(0)) ln frac(b, a).
$
_Решение._ $square$ Пусть $f$ гладкая и $f'$ интегрируема. Запишем $f(a x) - f(b x) = -x integral_a^b f'(t x) d t$, поэтому
$
  integral_0^(+oo) frac(f(a x) - f(b x), x) d x = -integral_a^b integral_0^(+oo) f'(t x) d x d t.
$
Во внутреннем интеграле замена $y = t x$ ($t > 0$) даёт $integral_0^(+oo) f'(y) d y \/ t = (f(oo) - f(0))\/t$. Тогда выражение равно
$
  -(f(oo) - f(0)) integral_a^b frac(d t, t) = (f(oo) - f(0)) ln frac(b, a).
$
Для общего случая применяется аппроксимация или сглаживание. $square.filled$

=== Разложение на простейшие дроби

Пусть нам дано поле рациональных дробей $op("Quot") K[x] $ кольца многочленов $K[x]$.

#theorem([

#emoji.book.red _Теорема._ Если правильная дробь $f/g in op("Quot") K[x]$ и $g = p_1^(k_1) dot p_2^(k_2) dot ... dot p_s^(k_s)$ --- разложение знаменателя на неприводимые многочлены, то дробь $f/g$ единственным образом можно разложить в сумму рациональных дробей со знаменателями 
$
  p_1, p_2^2, ..., p_1^k_1, p_2, ..., p_s^(k_s - 1), p_s^(k_s) .
$
])

Для случая $K = RR$, который нас и интересует, неприводимые многочлены либо линейны, либо квадратичны с корнями из $CC \\ RR$. 


_Следствие._ Пусть над полем $K$ имеет место $g = (x-c_1)(x-c_2)...(x-c_n)$ и все $c_i$ различны, тогда из представления в сумму простейший дробей имеем 
$
  f/g = a_1/(x-c_1) + a_2/(x-c_2) + ... + (a_n)/(x-c_n),
$

откуда при $x = c_i$ получаем
$
  f(c_i) = a_i (c_i - c_1)...(c_i - c_(i-1)) (c_i - c_(i+1))...(c_i - c_n) = a_i dot g'(c_i).
$
Поэтому коэффициенты $a_i$ можно найти, разделив значение числителя на значение формальной производной знаменталя:
$
  a_i = f(c_i)/(g'(c_i)).
$
В итоге разложение правильной дроби $f/g$ будет выглядеть так:

$
  f/g = sum_(i=1)^n f(c_i)/((x-c_i) g'(c_i)).
$

#emoji.quest *Задачи:*

+ Пусть $n in NN$ и $epsilon_0, ..., epsilon_(n-1) in root(n, 1)$ --- корни из единицы. Доказать, что 
  $
    1/(x^n - 1) = 1/n sum_(i=0)^(n-1) epsilon_i / (x - epsilon_i).
  $
 #emoji.pen _Решение._ $square$ Согласно следствию из теоремы о разложении правильной дроби, $c_i = epsilon_i$, $f(c_i) = 1$, $g'(c_i) = n x^(n-1) #line(angle: 1.57rad, stroke: 0.5pt)_(x=epsilon_i ) = n epsilon_i^(n-1)$. Поэтому 
 $
   1/(x^n - 1) = sum_(i=0)^(n-1) 1/((x - epsilon_i) n epsilon_i^(n-1)) = 1/n sum_(i=0)^(n-1) epsilon_i / (x - epsilon_i). space square.filled
 $ 




=== Интегрирование биномиальных дифференциалов

Следующая теорема Чебышева устанавливает критерий интегрируемости биномиальных дифференциалов в элементарных функциях, и показывает, какой заменой можно свести интеграл к рациональной функции.

#theorem([
 _Теорема._ Интеграл $int x^m (a + b x^n)^p d x$ выражается в элементарных функциях тогда и только тогда, когда выполняется хотя бы одно из условий:

1. $p in ZZ$.

  В этом случае производится замена $t = x^(1/r)$, где $r$ --- обший знаменатель дробей $m$ и $n$.

2. $frac(m+1, n) in ZZ$.

  В этом случае замена $(b + a x^n) = t^s,$ где $s$ --- знаменатель дроби $p = q/s$.
  
3. $frac(m+1, n) + p in ZZ$.
  В этом случае делаем замену $(b + a x^(-n)) = t^s$, где s --- знаменатель дроби $p = q/s$

])


=== Интегрирование тригонометрических функций 

Интеграл $int R(sin x, cos x) d x$ можно в любом случае свести к рациональному с помощью универсальной тригонометрической подстановки: 
$
  int R(sin x, cos x) d x = int R((2t)/(1 + t^2), (1-t^2)/(1 + t^2)) (2 d t)/(1 + t^2).
$


=== Использование вычетов 

Если у функции $f$ нет изолированных особых точек на $RR$, то при вычислении интегралов $limits(int)_(-oo)^(+oo) f(x) d x$ можно использовать теорему Коши о вычетах в связке со следующими утверждениями: 

+ Пусть $f(z)$ регулярна в $op("Im") z >= 0$ за исключением $n$ полюсов, не лежащих на $op("Im") z = 0$. Тогда если $limits(lim)_(z->oo) z f(z) = 0$, то 
  $
    #[v.p.] int_(-oo)^(+oo) f(x) d x = 2 pi i sum_(k=1)^n Res(f(z), z_k).
  $
+ Пусть $f(z)$ регулярна в $op("Im") z >= 0$ за исключением $n$ полюсов, не лежащих на $op("Im") z = 0$. Тогда если $limits(lim)_(z->oo) z f(z) = 0$, то $forall alpha > 0$
  $
    #[v.p.] int_(-oo)^(+oo) f(x) e^(i alpha x) d x = 2 pi i sum_(k=1)^n Res([f(z)e^(i alpha z)], z_k). 
  $

Здесь v. p. означает главное значение интеграла по Коши: $limits(lim)_(R->+oo) limits(int)_(-R)^R f(x) d x$ и его сущестовавание не гарантирует сходимость. 


#emoji.quest *Задачи:*

+ Найти интеграл 
  $
    int_(-oo)^(+oo) (d x) / (x^4 + x^3 + x^2 + x + 1) = space ?
  $
  Решение. $square$ Пусть $f(z) = 1/(z^4 + z^3 + z^2 + z + 1)$. У этой функции нет особенностей на $RR$, а корнями знаменателя являются корни из единицы 5 степени кроме самой единицы: $z^4 + z^3 + z^2 + z + 1 = (z^5 - 1)/(z-1)$. В $op("Im") z > 0$ лежат только корни 
  $
  epsilon_1 =  cos((2pi)/5) + i sin((2pi)/5), \
  epsilon_2 = cos((4pi)/5) + i sin((4pi)/5).
  $
  #align(center, image("/calculus/media/roots5.png", width: 50%))
  По формуле Виета: $epsilon_0 + epsilon_1 + ... + epsilon_4 = 0$, следовательно, $2 cos((4pi)/5) + 2 cos((2 pi)/5) = 0$. Если $t = cos((2 pi)/5)$, то $cos((4pi)/5) = 2 t^2 - 1$. Тогда $4t^2 + 2t - 1 = 0$, значит
  $
    cos((2pi)/5) = (sqrt(5) - 1)/4, \
    cos((4pi)/5) = -frac(sqrt(5) + 1, 4)
  $
  
  Заметим, что $f(z) = 1/(z^4 + z^3 + z^2 + z + 1) = (z-1)/(z^5-1)$ (так как $z^4 + z^3 + z^2 + z + 1 = (z^5 - 1)/(z-1)$ при $z != 1$). Вычет в простом полюсе $epsilon_k$:
  $
    Res(f, epsilon_k) = lim_(z -> epsilon_k) (z - epsilon_k) (z-1)/(z^5 - 1) = (epsilon_k - 1) / (5 epsilon_k^4)
  $
  
  Поскольку $epsilon_k^5 = 1$, имеем $epsilon_k^4 = 1/epsilon_k$:
  $
    Res(f, epsilon_k) = (epsilon_k - 1) epsilon_k / 5 = (epsilon_k^2 - epsilon_k)/5
  $
  
  По теореме о вычетах:
  $
    int_(-oo)^(+oo) (d x) / (x^4 + x^3 + x^2 + x + 1) = 2 pi i sum_(k=1)^2 (epsilon_k^2 - epsilon_k)/5 = (2pi i)/5 (epsilon_1^2 + epsilon_2^2 - epsilon_1 - epsilon_2)
  $
  
  Имеем $epsilon_1 = e^(2pi i/5) = cos((2pi)/5) + i sin((2pi)/5)$ и $epsilon_2 = e^(4pi i/5) = cos((4pi)/5) + i sin((4pi)/5)$. 
  
  Тогда:
  $
    epsilon_1^2 = e^(4pi i/5) = cos((4pi)/5) + i sin((4pi)/5), \
    epsilon_2^2 = e^(8pi i/5) = cos((8pi)/5) + i sin((8pi)/5) = cos(-(2pi)/5) + \
    + i sin(-(2pi)/5) = cos((2pi)/5) - i sin((2pi)/5)
  $
  
  Поэтому:
  $
    epsilon_1^2 + epsilon_2^2 - epsilon_1 - epsilon_2 = (cos((4pi)/5) + cos((2pi)/5) - cos((2pi)/5) - cos((4pi)/5)) + \
    + i(sin((4pi)/5) - sin((2pi)/5) - sin((2pi)/5) - sin((4pi)/5)) \
    = i(- 2 sin((2pi)/5)) = -2i sin((2pi)/5)
  $
  
  По теореме о вычетах:
  $
    int_(-oo)^(+oo) (d x) / (x^4 + x^3 + x^2 + x + 1) = (2pi i)/5 · (-2i sin((2pi)/5)) = (2pi)/5 · 2 sin((2pi)/5) = (4pi sin((2pi)/5))/5
  $
  
  Найдём $sin((2pi)/5)$ через косинус. Из $cos((2pi)/5) = (sqrt(5) - 1)/4$ по основному тригонометрическому тождеству:
  $
    sin^2((2pi)/5) = 1 - cos^2((2pi)/5) = 1 - ((sqrt(5) - 1)/4)^2 = 1 - (6 - 2sqrt(5))/16 = (10 + 2sqrt(5))/16
  $
  
  Поскольку $sin((2pi)/5) > 0$:
  $
    sin((2pi)/5) = sqrt((10 + 2sqrt(5))/16) = sqrt(10 + 2sqrt(5))/4
  $
  
  Тогда:
  $
    int_(-oo)^(+oo) (d x) / (x^4 + x^3 + x^2 + x + 1) = (4pi)/5 · sqrt(10 + 2sqrt(5))/4 = (pi sqrt(10 + 2sqrt(5)))/5
  $

  $square.filled$

=== Подборка задач

_Вычислить интегралы._
+ $integral_0^1 frac(ln(1 + x), 1 + x^2) d x$. Указание: подстановка $x = tan t$ и симметрия $t -> pi\/4 - t$; ответ $frac(pi, 8) ln 2$.
+ $integral_0^(pi\/2) frac(d x, 1 + tan^alpha x)$ для $alpha in RR$. Ответ: $pi\/4$ (замена $x -> pi\/2 - x$).
+ $integral_0^1 frac(x^4 (1 - x)^4, 1 + x^2) d x$. Ответ: $frac(22, 7) - pi$ (разложение числителя и деление; классический пример).
+ $integral_0^1 frac(ln x, 1 - x) d x = -frac(pi^2, 6)$ (разложение в ряд или дифференцирование бета-функции).
+ $integral_0^(+oo) frac(d x, (1 + x^2)(1 + x^alpha)) = frac(pi, 4)$ для любого $alpha in RR$. Указание: $x -> 1\/x$ и сложение.
+ $integral_0^(+oo) frac(sin x, x) d x = frac(pi, 2)$ (дифференцирование по параметру или вычеты).
+ $integral_0^(2 pi) ln abs(sin x) d x = -2 pi ln 2$; вывести из разложения произведения или из $integral_0^(pi\/2) ln sin x d x$.
+ $integral_0^1 frac(arctan x, x) d x = G$ (постоянная Каталана); доказать сходимость и выразить через ряд $sum (-1)^n\/(2n+1)^2$.

_На доказательство._
+ Доказать, что если $f$ интегрируема на $[a,b]$ и $integral_a^b f(x) g(x) d x = 0$ для всех непрерывных $g$, то $f = 0$ почти всюду (в рамках Римана --- в точках непрерывности).
+ Доказать неравенство Коши---Шварца для интегралов: $(integral_a^b f g)^2 <= integral_a^b f^2 integral_a^b g^2$ (из неотрицательности $integral (f + t g)^2$ как квадратного трёхчлена по $t$).
+ Пусть $f$ непрерывна и периодична с периодом $T$. Доказать, что $integral_a^(a+T) f(x) d x$ не зависит от $a$.
+ Доказать, что $integral_0^1 x^m (1 - x)^n d x = frac(m! n!, (m+n+1)!) $ для целых $m, n >= 0$ (интегрирование по частям или бета-функция).
+ Олимпиадная задача: найти $lim_(n -> oo) n integral_0^1 x^n f(x) d x$ для непрерывной $f$ (ответ: $f(1)$; оценка через $abs(f(x) - f(1))$ и $integral x^n$).
+ Олимпиадная задача: доказать, что $integral_0^(pi\/2) sin^n x d x = integral_0^(pi\/2) cos^n x d x$ и что эта величина убывает с ростом $n$; вывести рекуррентную формулу Валлиса $I_n = frac(n-1, n) I_(n-2)$.

_Ответы к вычислительным задачам._ $frac(pi, 8) ln 2$; $pi\/4$; $frac(22, 7) - pi$; $-pi^2\/6$; $pi\/4$; $pi\/2$; $-2 pi ln 2$; $G$.
