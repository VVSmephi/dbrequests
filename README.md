# SQL Assignment — Базы данных (МИФИ)

Практическое задание по SQL: создание таблиц, наполнение данными и решение 13 задач на четырёх базах данных.

## Цель проекта

Закрепить навыки работы с SQL: SELECT с JOIN, агрегатные функции, подзапросы, CTE, UNION, рекурсивные запросы (RECURSIVE).

## Структура репозитория

```
db/
├── vehicles/          # Транспортные средства (2 задачи, 6 баллов)
│   ├── schema_mysql.sql
│   ├── schema_postgresql.sql
│   ├── data.sql
│   ├── task1.sql
│   └── task2.sql
├── racing/            # Автомобильные гонки (5 задач, 20 баллов)
│   ├── schema_mysql.sql
│   ├── schema_postgresql.sql
│   ├── data.sql
│   ├── task1.sql … task5.sql
├── hotels/            # Бронирование отелей (3 задачи, 12 баллов)
│   ├── schema_mysql.sql
│   ├── schema_postgresql.sql
│   ├── data.sql
│   ├── task1.sql … task3.sql
├── organization/      # Структура организации (3 задачи, 12 баллов)
│   ├── schema_mysql.sql
│   ├── schema_postgresql.sql
│   ├── data.sql
│   ├── task1.sql … task3.sql
└── README.md
```

## Базы данных

| База | Таблицы | Задачи |
|------|---------|--------|
| **vehicles** | Vehicle, Car, Motorcycle, Bicycle | Фильтрация, UNION |
| **racing** | Classes, Cars, Races, Results | Агрегация, CTE, оконные сравнения |
| **hotels** | Hotel, Room, Customer, Booking | GROUP BY, HAVING, STRING_AGG |
| **organization** | Departments, Roles, Employees, Projects, Tasks | RECURSIVE CTE |

## Запуск и тестирование

### PostgreSQL

```bash
# Создание базы (пример для vehicles)
createdb vehicles_db
psql -d vehicles_db -f vehicles/schema_postgresql.sql
psql -d vehicles_db -f vehicles/data.sql
psql -d vehicles_db -f vehicles/task1.sql
```

### MySQL

```bash
mysql -u root -p -e "CREATE DATABASE vehicles_db;"
mysql -u root -p vehicles_db < vehicles/schema_mysql.sql
mysql -u root -p vehicles_db < vehicles/data.sql
mysql -u root -p vehicles_db < vehicles/task1.sql
```

Повторите те же шаги для `racing`, `hotels`, `organization`, подставив соответствующие файлы схемы и данных.

### Примечания по совместимости

- Основной синтаксис — **PostgreSQL**.
- В файлах с задачами для **hotels** и **organization** есть комментарии с эквивалентами для MySQL (`GROUP_CONCAT` вместо `STRING_AGG`, `DATEDIFF` вместо разности дат).
- В **vehicles/task2.sql** для MySQL используйте `ORDER BY horsepower IS NULL, horsepower DESC` вместо `NULLS LAST`.

## Список задач

### Vehicles (6 баллов)
1. Спортивные мотоциклы: мощность > 150, цена < 20000, тип Sport
2. UNION автомобилей, мотоциклов и велосипедов по критериям

### Racing (20 баллов)
1. Лучший автомобиль в каждом классе (мин. средняя позиция)
2. Лучший автомобиль среди всех
3. Классы с наименьшей средней позицией
4. Автомобили лучше среднего по своему классу
5. Автомобили с низкой средней позицией (> 3.0)

### Hotels (12 баллов)
1. Клиенты с > 2 бронированиями в разных отелях
2. Пересечение: много бронирований в разных отелях + сумма > 500
3. Предпочитаемый тип отеля (Дешёвый / Средний / Дорогой)

### Organization (12 баллов)
1. Рекурсивный обход иерархии от Ивана Иванова
2. То же + количество задач и прямых подчинённых
3. Менеджеры с подчинёнными (полная иерархия)

## Автор

Задание выполнено в рамках курса по базам данных, МИФИ.
