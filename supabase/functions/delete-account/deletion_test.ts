import { deleteOwnAccount } from './deletion.ts';

const confirmation = { expectedId: 'sample', confirm: 'DELETE' };

Deno.test('interrupted cleanup resumes without closing early', async () => {
  const pending = ['sample/first', 'sample/second'];
  let interrupted = false;
  const closed: boolean[] = [];
  const operations = {
    inspect: async () => ({ blocked: false, paths: pending.slice(0, 1) }),
    async remove() {
      if (pending.length === 1 && !interrupted) {
        interrupted = true;
        throw new Error('offline');
      }
      pending.shift();
    },
    async close() { closed.push(pending.length === 0); },
  };
  try {
    await deleteOwnAccount('sample', confirmation, operations);
    throw new Error('expected interruption');
  } catch (error) {
    if (!(error instanceof Error) || error.message !== 'offline') throw error;
  }
  if (closed.length || pending.length !== 1) throw new Error('early close');
  const status = await deleteOwnAccount('sample', confirmation, operations);
  if (status !== 200 || closed.length !== 1 || !closed[0]) throw new Error('retry');
});

Deno.test('missing consent, switched accounts and staff never delete', async () => {
  const unexpected = () => { throw new Error('Unexpected deletion'); };
  const operations = { inspect: async () => ({ blocked: true }), remove: unexpected, close: unexpected };
  for (const body of [null, {}, { ...confirmation, expectedId: 'other' }]) {
    if (await deleteOwnAccount('sample', body, operations) !== 400) throw new Error('confirmation');
  }
  if (await deleteOwnAccount('sample', confirmation, operations) !== 409) throw new Error('staff');
});

Deno.test('clean nested files before closing and stop on stalled cleanup', async () => {
  for (const stalled of [true, false]) {
    let closed = false;
    const files = ['sample/a/b', 'sample/c'];
    const status = await deleteOwnAccount('sample', confirmation, {
      inspect: async () => ({ blocked: false, paths: files.slice(0, 1) }),
      remove: async () => { if (!stalled) files.shift(); },
      close: async () => { closed = true; },
    });
    if (closed === stalled || status !== (stalled ? 500 : 200)) throw new Error('cleanup');
  }
});