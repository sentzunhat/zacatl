import { describe, it, expect, vi, beforeEach } from 'vitest';

import { createPageAdapter } from '../../../../../../../src/service/platforms/server/providers/fastify/page-adapter';

type MockFastifyServer = {
  register: ReturnType<typeof vi.fn>;
  setNotFoundHandler: ReturnType<typeof vi.fn>;
  sendFile: ReturnType<typeof vi.fn>;
};

type NotFoundRequest = {
  raw: { url?: string };
  method: string;
  url?: string;
};
type NotFoundReply = Record<string, unknown>;
type NotFoundHandler = (request: NotFoundRequest, reply: NotFoundReply) => Promise<void>;

describe('FastifyPageAdapter', () => {
  let adapter: ReturnType<typeof createPageAdapter>;
  let mockServer: MockFastifyServer;
  let notFoundHandler: NotFoundHandler = async () => {};

  beforeEach(() => {
    vi.clearAllMocks();
    mockServer = {
      register: vi.fn(),
      setNotFoundHandler: vi.fn((fn: unknown) => {
        notFoundHandler = fn as NotFoundHandler;
      }),
      sendFile: vi.fn(),
    };
    adapter = createPageAdapter(mockServer as never);
  });

  describe('registerStaticFiles', () => {
    it('should register fastify-static with the given root', () => {
      adapter.registerStaticFiles({ root: '/dist/client' });

      expect(mockServer.register).toHaveBeenCalledOnce();
      const firstCall = mockServer.register.mock.calls[0];
      expect(firstCall).toBeDefined();
      const [, options] = firstCall as [unknown, { root?: string; prefix?: string; dotfiles?: string }];
      expect(options.root).toBe('/dist/client');
      expect(options.dotfiles).toBe('ignore');
    });

    it('should include prefix when provided', () => {
      adapter.registerStaticFiles({ root: '/dist/client', prefix: '/assets/' });

      const firstCall = mockServer.register.mock.calls[0];
      expect(firstCall).toBeDefined();
      const [, options] = firstCall as [unknown, { root?: string; prefix?: string }];
      expect(options.prefix).toBe('/assets/');
    });

    it('should pass cache options through to fastify-static and no-cache html via setHeaders', () => {
      adapter.registerStaticFiles({ root: '/dist/client', cache: { maxAge: '1y', immutable: true } });

      const firstCall = mockServer.register.mock.calls[0];
      const [, options] = firstCall as [
        unknown,
        { maxAge?: string; immutable?: boolean; setHeaders?: (res: unknown, path: string) => void },
      ];
      expect(options.maxAge).toBe('1y');
      expect(options.immutable).toBe(true);

      // Raw ServerResponse shape (pre-v10 @fastify/static)
      const res = { setHeader: vi.fn() };
      options.setHeaders?.(res, '/dist/client/index.html');
      expect(res.setHeader).toHaveBeenCalledWith('Cache-Control', 'no-cache');
      res.setHeader.mockClear();
      options.setHeaders?.(res, '/dist/client/assets/app-abc123.js');
      expect(res.setHeader).not.toHaveBeenCalled();

      // Fastify Reply shape (@fastify/static v10 passes the Reply)
      const reply = { header: vi.fn() };
      options.setHeaders?.(reply, '/dist/client/index.html');
      expect(reply.header).toHaveBeenCalledWith('Cache-Control', 'no-cache');
    });

    it('should not include prefix when not provided', () => {
      adapter.registerStaticFiles({ root: '/dist/client' });

      const firstCall = mockServer.register.mock.calls[0];
      expect(firstCall).toBeDefined();
      const [, options] = firstCall as [unknown, { root?: string; prefix?: string }];
      expect(options.prefix).toBeUndefined();
    });
  });

  describe('registerSpaFallback', () => {
    beforeEach(() => {
      adapter.registerSpaFallback({ api: '/api' }, '/dist/client');
    });

    it('should call setNotFoundHandler once', () => {
      expect(mockServer.setNotFoundHandler).toHaveBeenCalledOnce();
    });

    it('should return structured 404 for API routes', async () => {
      const reply = { status: vi.fn().mockReturnThis(), send: vi.fn() };
      const request = { raw: { url: '/api/users' }, method: 'GET', url: '/api/users' };

      await notFoundHandler(request, reply);

      expect(reply.status).toHaveBeenCalledWith(404);
      expect(reply.send).toHaveBeenCalledWith(
        expect.objectContaining({ code: 404, error: 'Not Found' }),
      );
    });

    it('should serve asset files for /assets/ paths', async () => {
      const reply = { sendFile: vi.fn(), type: vi.fn(), header: vi.fn() };
      const request = { raw: { url: '/assets/main.js' }, method: 'GET', url: '/assets/main.js' };

      await notFoundHandler(request, reply);

      expect(reply.sendFile).toHaveBeenCalledWith('assets/main.js', '/dist/client');
    });

    it('should serve index.html for SPA deep link routes', async () => {
      const reply = { sendFile: vi.fn(), type: vi.fn(), header: vi.fn() };
      const request = { raw: { url: '/patients/123' }, method: 'GET', url: '/patients/123' };

      await notFoundHandler(request, reply);

      expect(reply.type).toHaveBeenCalledWith('text/html; charset=utf-8');
      expect(reply.sendFile).toHaveBeenCalledWith('index.html', '/dist/client');
    });

    it('should serve index.html for root SPA route', async () => {
      const reply = { sendFile: vi.fn(), type: vi.fn(), header: vi.fn() };
      const request = { raw: { url: '/' }, method: 'GET', url: '/' };

      await notFoundHandler(request, reply);

      expect(reply.type).toHaveBeenCalledWith('text/html; charset=utf-8');
      expect(reply.sendFile).toHaveBeenCalledWith('index.html', '/dist/client');
    });

    it('should not fall back to index.html for API subroutes', async () => {
      const reply = { status: vi.fn().mockReturnThis(), send: vi.fn() };
      const request = {
        raw: { url: '/api/health/check' },
        method: 'GET',
        url: '/api/health/check',
      };

      await notFoundHandler(request, reply);

      expect(reply.status).toHaveBeenCalledWith(404);
    });
  });

  describe('registerSpaFallback with missing URL', () => {
    it('should treat undefined url as root and fall back to index.html', async () => {
      adapter.registerSpaFallback({ api: '/api' }, '/dist/client');
      const reply = { sendFile: vi.fn(), type: vi.fn(), header: vi.fn() };
      const request = { raw: {}, method: 'GET' };

      await notFoundHandler(request, reply);

      expect(reply.sendFile).toHaveBeenCalledWith('index.html', '/dist/client');
    });
  });

  it('returns a JSON 404 under a configured API prefix instead of the HTML fallback', async () => {
    adapter.registerSpaFallback({ api: '/v1' }, '/dist/client');
    const reply = { status: vi.fn().mockReturnThis(), send: vi.fn(), sendFile: vi.fn() };

    await notFoundHandler({ raw: { url: '/v1/missing' }, method: 'GET', url: '/v1/missing' }, reply);

    expect(reply.status).toHaveBeenCalledWith(404);
    expect(reply.send).toHaveBeenCalledWith(expect.objectContaining({ error: 'Not Found' }));
    expect(reply.sendFile).not.toHaveBeenCalled();
  });

  describe('register', () => {
    it('should resolve without error', async () => {
      await expect(adapter.register()).resolves.toBeUndefined();
    });
  });
});
