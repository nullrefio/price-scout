import { Type } from '@angular/core';
import { Mock, vi } from 'vitest';

export type Spied<T> = T & {
  [K in keyof T]: T[K] extends (...args: never[]) => unknown ? T[K] & Mock : T[K];
};

/** A test double with every method of the class, and of its base classes, turned into a vi.fn(). */
export function autoSpy<T>(type: Type<T>): Spied<T> {
  const spy: Record<string, Mock> = {};
  let prototype: object | null = type.prototype as object;
  while (prototype && prototype !== Object.prototype) {
    for (const name of Object.getOwnPropertyNames(prototype)) {
      const descriptor = Object.getOwnPropertyDescriptor(prototype, name);
      if (name !== 'constructor' && typeof descriptor?.value === 'function') {
        spy[name] ??= vi.fn();
      }
    }
    prototype = Object.getPrototypeOf(prototype) as object | null;
  }
  return spy as unknown as Spied<T>;
}
