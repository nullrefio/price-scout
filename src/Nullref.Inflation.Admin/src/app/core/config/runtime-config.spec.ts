import { loadApiUrl } from './runtime-config';

const answer = (body: string, status = 200) =>
  (() => Promise.resolve(new Response(body, { status }))) as typeof fetch;

describe('loadApiUrl', () => {
  it('takes the address from config.json, without a trailing slash', async () => {
    expect(await loadApiUrl(answer('{"apiUrl":"https://admin.example.test/"}'))).toBe(
      'https://admin.example.test',
    );
  });

  it('asks for config.json beside the page, so that it follows the base href', async () => {
    let asked = '';
    await loadApiUrl(((url: string) => {
      asked = url;
      return Promise.resolve(new Response('{}'));
    }) as typeof fetch);

    expect(asked).toBe('config.json');
  });

  it('falls back to the same site when there is no usable config', async () => {
    expect(await loadApiUrl(answer('{"apiUrl":""}'))).toBe('');
    expect(await loadApiUrl(answer('<!doctype html>'))).toBe('');
    expect(await loadApiUrl(answer('', 404))).toBe('');
    expect(await loadApiUrl(() => Promise.reject(new Error('offline')))).toBe('');
  });
});
