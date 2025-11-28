package com.iprody.app.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Import;
import org.springframework.transaction.annotation.EnableTransactionManagement;


@Configuration
@EnableTransactionManagement  // Активация управления транзакциями
@ComponentScan(basePackages = {
        "com.iprody.app.service",
        "com.iprody.app.dao",
        "com.iprody.app.controller"
})
@Import({
        DatabaseConfig.class,     // Конфигурация БД
        WebConfig.class,          // Веб-настройки
})
public class AppConfig {

    /**
     * Базовые настройки приложения:
     * 1. Сканирование основных пакетов
     * 2. Импорт специализированных конфигураций
     * 3. Глобальные настройки
     */

    @Bean
    public ModelMapper modelMapper() {
        ModelMapper mapper = new ModelMapper();
        mapper.getConfiguration()
                .setMatchingStrategy(MatchingStrategies.STRICT);
        return mapper;
    }



}
