import { describe, expect, it } from 'vitest';
import { greet } from './index.js';

describe('greet', () => {
  it('greets by name', () => {
    expect(greet('Luna')).toBe('Hello, Luna!');
  });
  it('falls back to world for an empty name', () => {
    expect(greet('')).toBe('Hello, world!');
  });
});
