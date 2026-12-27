/**
 * The API's address, chosen at deploy time: the web server answers config.json beside index.html.
 * Empty, or no usable answer, means the site's own address.
 * The path is relative, so that it follows the base href: the dashboard is served from /admin-1973/, not from the root.
 */
export async function loadApiUrl(request: typeof fetch = fetch): Promise<string> {
  try {
    const response = await request('config.json', { cache: 'no-store' });
    if (!response.ok) {
      return '';
    }
    const config = (await response.json()) as { apiUrl?: unknown };
    return typeof config.apiUrl === 'string' ? config.apiUrl.replace(/\/+$/, '') : '';
  } catch {
    return '';
  }
}
