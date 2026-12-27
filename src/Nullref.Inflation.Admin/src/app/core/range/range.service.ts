import { Injectable, signal } from '@angular/core';

export interface RangeOption {
  label: string;
  /** Undefined means all time. */
  days: number | undefined;
}

export const RANGE_OPTIONS: RangeOption[] = [
  { label: '7 days', days: 7 },
  { label: '30 days', days: 30 },
  { label: '90 days', days: 90 },
  { label: 'All time', days: undefined },
];

/** The period every ranged page shows. Days are UTC calendar days. */
@Injectable({ providedIn: 'root' })
export class RangeService {
  readonly days = signal<number | undefined>(30);
}
