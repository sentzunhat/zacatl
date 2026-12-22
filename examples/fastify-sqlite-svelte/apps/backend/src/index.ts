/**
 * Fastify + SQLite (Sequelize)
 * Entry Point
 */

import '@sentzunhat/zacatl/third-party/dependency-injection/reflect-metadata';
import { Fastify, serializerCompiler, validatorCompiler } from '@sentzunhat/zacatl/third-party/fastify';
import { createLogger, PinoLoggerAdapter, toFastifyLogger } from '@sentzunhat/zacatl/logs';
import { Sequelize } from '@sentzunhat/zacatl/third-party/databases/sequelize';
import { Service } from '@sentzunhat/zacatl/service';
import { API_PREFIX, config, createServiceConfig } from './config';
import { initGreetingModel } from './infrastructure/greetings/models/greeting.model';

let activeService: Service | null = null;
async function main() {
  console.log('🚀 Starting Fastify + SQLite (Sequelize) Example');
  console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━');

  try {
    // Initialize Fastify
    // One pino adapter for the app, Zacatl, and Fastify's request.log / reply.log
    const loggerAdapter = new PinoLoggerAdapter();
    const logger = createLogger(loggerAdapter);
    const fastify = Fastify({ loggerInstance: toFastifyLogger(loggerAdapter) });

    // Set up Zod validation for Fastify
    fastify.setValidatorCompiler(validatorCompiler);
    fastify.setSerializerCompiler(serializerCompiler);

    // Centralized error handler (real-world pattern)
    fastify.setErrorHandler(async (error: Error & { statusCode?: number }, request, reply) => {
      const statusCode = error.statusCode || 500;

      // Log through the shared logger (includes the request id)
      if (statusCode >= 500) {
        request.log.error({ err: error }, 'Request failed');
      } else {
        request.log.info({ err: error }, 'Request rejected');
      }

      // Send clean error response
      await reply.status(statusCode).send({
        error: {
          message: statusCode >= 500 ? 'Internal Server Error' : error.message,
          statusCode,
        },
      });
    });

    // Initialize Sequelize
    const sequelize = new Sequelize({
      dialect: 'sqlite',
      logging: false,
      storage: config.databaseUrl.replace('sqlite:', ''),
    });

    // Model must be registered with Sequelize before Service construction,
    // since DI resolves repositories synchronously at construction time —
    // onDatabaseConnected (async) runs too late for that first resolution.
    initGreetingModel(sequelize);

    // Create and start service - DI registration happens automatically via layers
    const serviceConfig = createServiceConfig(fastify, sequelize, logger);
    const service = new Service(serviceConfig);
    activeService = service;

    // Development data stays on this machine; the production container listens on its network.
    const host = process.env['HOST'] || (process.env['NODE_ENV'] === 'production' ? '0.0.0.0' : '127.0.0.1');
    await service.start({ host, port: config.port });

    console.log(`✓ Server running on http://localhost:${config.port}`);
    console.log('\n📚 Available endpoints:');
    console.log(`  GET    ${API_PREFIX}/greetings              - Get all greetings`);
    console.log(`  GET    ${API_PREFIX}/greetings/:id          - Get greeting by ID`);
    console.log(`  GET    ${API_PREFIX}/greetings/random/:lang - Get random greeting by language`);
    console.log(`  POST   ${API_PREFIX}/greetings              - Create new greeting`);
    console.log(`  PUT    ${API_PREFIX}/greetings/:id              - Update a greeting`);
    console.log(`  DELETE ${API_PREFIX}/greetings/:id          - Delete greeting`);
    console.log(`\n💡 Try: curl http://localhost:${config.port}${API_PREFIX}/greetings`);
    console.log('━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n');
  } catch (error) {
    console.error('❌ Failed to start service:', error);
    process.exit(1);
  }
}

// Handle graceful shutdown
const shutdown = (): void => {
  console.log('\n👋 Shutting down gracefully...');
  (activeService?.stop() ?? Promise.resolve()).finally(() => process.exit(0));
};

process.on('SIGINT', shutdown);
process.on('SIGTERM', shutdown);

main();
