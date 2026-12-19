type Operations = {
  inspect: () => Promise<{ blocked: boolean; paths?: string[] }>;
  remove: (paths: string[]) => Promise<void>;
  close: () => Promise<void>;
};

export async function deleteOwnAccount(
  userId: string,
  request: { confirm?: unknown; expectedId?: unknown } | null,
  operations: Operations,
) {
  if (!userId || request?.confirm !== 'DELETE' || request.expectedId !== userId) return 400;
  let lastFirst: string | undefined;
  for (;;) {
    const batch = await operations.inspect();
    if (batch.blocked !== false) return 409;
    const paths = batch.paths;
    if (!Array.isArray(paths) || paths.some(path => !path.startsWith(`${userId}/`))) return 500;
    if (!paths.length) break;
    if (paths[0] === lastFirst) return 500;
    lastFirst = paths[0];
    await operations.remove(paths);
  }
  await operations.close();
  return 200;
}