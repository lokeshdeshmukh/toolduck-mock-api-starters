/**
 * Typed Fetch wrapper for testing happy paths & X-Mock-Scenario error states
 * against https://toolduck.in/mock-api/ endpoints.
 */

export interface MockUser {
  id: number;
  name: string;
  email: string;
  role?: string;
}

export interface UsersResponse {
  request_id: string;
  page: string;
  users: MockUser[];
  generated_at: string;
}

export async function fetchMockUsers(
  baseUrl: string,
  options: { page?: number; scenario?: string; timeoutMs?: number } = {}
): Promise<UsersResponse> {
  const controller = new AbortController();
  const timer = setTimeout(() => controller.abort(), options.timeoutMs ?? 6000);

  const headers: Record<string, string> = {
    Accept: 'application/json',
  };
  if (options.scenario) {
    headers['X-Mock-Scenario'] = options.scenario;
  }

  try {
    const page = options.page ?? 1;
    const res = await fetch(`${baseUrl.replace(/\/$/, '')}/users?page=${page}`, {
      method: 'GET',
      headers,
      signal: controller.signal,
    });

    if (!res.ok) {
      const errorText = await res.text();
      throw new Error(`Mock API HTTP ${res.status}: ${errorText}`);
    }

    return (await res.json()) as UsersResponse;
  } finally {
    clearTimeout(timer);
  }
}
