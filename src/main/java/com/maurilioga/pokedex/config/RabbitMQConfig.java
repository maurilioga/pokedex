package com.maurilioga.pokedex.config;

import org.springframework.amqp.core.*;
import org.springframework.amqp.rabbit.annotation.EnableRabbit;
import org.springframework.amqp.rabbit.connection.ConnectionFactory;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.amqp.support.converter.JacksonJsonMessageConverter;
import org.springframework.amqp.support.converter.MessageConverter;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Configuration
@EnableRabbit
public class RabbitMQConfig {

    public static final String EXCHANGE_SYNC = "pokedex.sync.topic";
    public static final String EXCHANGE_DLX = "pokedex.sync.dlx";
    public static final String QUEUE_SYNC = "sync.full";
    public static final String QUEUE_DLQ = "sync.full.dlq";
    public static final String ROUTING_KEY_SYNC = "sync.full";
    public static final String ROUTING_KEY_DLQ = "sync.full.dlq";

    private static final List<String> RESOURCES = List.of(
        "generation", "stat", "item-category", "move-learn-method",
        "encounter-method", "encounter-condition",
        "region", "type", "version-group", "encounter-condition-value",
        "ability", "location", "version", "item",
        "move", "nature", "location-area",
        "pokemon", "machine"
    );

    @Bean
    TopicExchange syncExchange() {
        return new TopicExchange(EXCHANGE_SYNC);
    }

    @Bean
    DirectExchange deadLetterExchange() {
        return new DirectExchange(EXCHANGE_DLX);
    }

    @Bean
    Queue syncQueue() {
        Map<String, Object> args = new HashMap<>();
        args.put("x-dead-letter-exchange", EXCHANGE_DLX);
        args.put("x-dead-letter-routing-key", ROUTING_KEY_DLQ);
        return new Queue(QUEUE_SYNC, true, false, false, args);
    }

    @Bean
    Queue deadLetterQueue() {
        return new Queue(QUEUE_DLQ, true);
    }

    @Bean
    Binding syncBinding() {
        return BindingBuilder
                .bind(syncQueue())
                .to(syncExchange())
                .with(ROUTING_KEY_SYNC);
    }

    @Bean
    Binding deadLetterBinding() {
        return BindingBuilder
                .bind(deadLetterQueue())
                .to(deadLetterExchange())
                .with(ROUTING_KEY_DLQ);
    }

    @Bean
    Declarables resourceQueues(TopicExchange syncExchange, DirectExchange deadLetterExchange) {
        List<Declarable> items = new ArrayList<>();

        for (String resource : RESOURCES) {
            String queueName = resource + ".sync";
            String dlqName = resource + ".sync.dlq";
            String routingKey = "sync." + resource + ".*";

            Map<String, Object> args = new HashMap<>();
            args.put("x-dead-letter-exchange", EXCHANGE_DLX);
            args.put("x-dead-letter-routing-key", dlqName);
            Queue queue = new Queue(queueName, true, false, false, args);
            items.add(queue);

            Queue dlq = new Queue(dlqName, true);
            items.add(dlq);

            items.add(BindingBuilder.bind(queue).to(syncExchange).with(routingKey));
            items.add(BindingBuilder.bind(dlq).to(deadLetterExchange).with(dlqName));
        }

        return new Declarables(items);
    }

    @Bean
    MessageConverter jsonMessageConverter() {
        return new JacksonJsonMessageConverter();
    }

    @Bean
    RabbitTemplate rabbitTemplate(ConnectionFactory connectionFactory, MessageConverter converter) {
        RabbitTemplate template = new RabbitTemplate(connectionFactory);
        template.setMessageConverter(converter);
        template.setExchange(EXCHANGE_SYNC);
        return template;
    }
}
