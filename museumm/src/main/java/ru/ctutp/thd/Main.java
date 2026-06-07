package ru.ctutp.thd;

import ru.ctutp.thd.dao.*;
import ru.ctutp.thd.model.*;
import ru.ctutp.thd.db.ConnectionManager;

import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

public class Main {

    public static void main(String[] args) {
        try {
            // 1: Добавление нового языка в справочник
            System.out.println("процесс 1: Добавление языка");
            LanguageDao langDao = new LanguageDao();

            Language italian = new Language("IT", "Итальянский");
            langDao.insert(italian);
            System.out.println("Добавлен: " + italian);

            System.out.println("Текущий список языков:");
            langDao.findAll().forEach(lang -> System.out.println("  " + lang.getName()));

            italian.setName("Итальянский язык");
            langDao.update(italian);
            System.out.println("Обновлён: " + langDao.findByCode("IT").get());

            langDao.delete("IT");
            System.out.println("Язык удалён (CRUD завершён).");

            // 2: Поиск посетителя по имени
            System.out.println("\nпроцесс 2: Поиск посетителя");
            VisitorDao visitorDao = new VisitorDao();
            var foundVisitor = visitorDao.findByName("Иван Иванов");
            foundVisitor.ifPresentOrElse(
                    v -> System.out.println("Найден: " + v),
                    () -> System.out.println("Посетитель с таким именем не найден.")
            );

            // 3: Массовое добавление цифровых двойников (batch)
            System.out.println("\nпроцесс 3: Batch-вставка цифровых двойников");
            DigitalTwinDao twinDao = new DigitalTwinDao();
            List<DigitalTwin> twins = List.of(
                    new DigitalTwin("3D-модель", "/models/vrglasses.glb", 1, "RU"),
                    new DigitalTwin("3D-модель", "/models/stories_en.glb", 1, "EN"),
                    new DigitalTwin("аудиогид", "/audio/exhibit2.mp3", 2, "RU")
            );
            int[] inserted = twinDao.batchInsert(twins);
            System.out.println("Вставлено двойников: " + inserted.length);

            // 4: Получение статистики по квестам
            System.out.println("\nпроцесс 4: Статистика по квестам");
            QuestStatsDao statsDao = new QuestStatsDao();
            statsDao.printQuestStatistics();

            // 5: Регистрация прохождения квеста (транзакция)
            System.out.println("\nпроцесс 5: Регистрация прохождения квеста");

            // Принудительно очищаем таблицу quest_passing перед тестом, чтобы избежать влияния старых данных
            try (Connection conn = ConnectionManager.getConnection();
                 Statement stmt = conn.createStatement()) {
                stmt.execute("TRUNCATE TABLE museum.quest_passing");
                System.out.println("Таблица quest_passing очищена для чистоты теста.");
            } catch (SQLException e) {
                System.out.println("Не удалось очистить таблицу (возможно, она уже пуста): " + e.getMessage());
            }

            QuestPassingDao passingDao = new QuestPassingDao();

            // Первая попытка – должна быть успешной (вставит новую запись)
            try {
                passingDao.registerQuestPassing(1, 1, "{\"answer\":\"first\"}");
            } catch (SQLException e) {
                System.out.println("Ошибка при первой попытке (не должно быть): " + e.getMessage());
            }

            // Вторая попытка – должна выбросить исключение (повторное прохождение)
            try {
                passingDao.registerQuestPassing(1, 1, "{\"answer\":\"second\"}");
            } catch (SQLException e) {
                System.out.println("Ожидаемая ошибка: " + e.getMessage());
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}