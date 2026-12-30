import assert from 'node:assert/strict';
import test from 'node:test';
import { departureFor } from './departure.ts';

test('the time follows the timetable when a trip moves', () => {
  const original = [{ route: 'A', departure: '09:10' }];
  const revised = [
    { route: 'B', departure: '09:10' },
    { route: 'A', departure: '09:25' }
  ];

  assert.equal(departureFor('A', original), '09:10');
  assert.equal(departureFor('A', revised), '09:25');
});

test('an unknown route has no departure', () => {
  assert.equal(departureFor('C', [{ route: 'A', departure: '09:10' }]), undefined);
});
