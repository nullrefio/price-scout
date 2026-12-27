import { TestBed } from '@angular/core/testing';
import { Column, DataTable } from './data-table';

interface Row {
  name: string;
  count: number;
}

describe('DataTable', () => {
  const columns: Column<Row>[] = [
    { heading: 'Name', value: (r) => r.name },
    { heading: 'Count', value: (r) => r.count, numeric: true },
  ];

  it('sorts numbers largest first, then the other way, and says which', async () => {
    const fixture = TestBed.createComponent(DataTable<Row>);
    fixture.componentRef.setInput('heading', 'Things');
    fixture.componentRef.setInput('columns', columns);
    fixture.componentRef.setInput('rows', [
      { name: 'a', count: 1 },
      { name: 'b', count: 3 },
    ]);
    await fixture.whenStable();
    const table = fixture.nativeElement as HTMLElement;
    const names = () =>
      [...table.querySelectorAll('tbody tr td:first-child')].map((td) => td.textContent!.trim());
    const header = table.querySelectorAll('th')[1];

    header.querySelector('button')!.click();
    await fixture.whenStable();
    expect(names()).toEqual(['b', 'a']);
    expect(header.getAttribute('aria-sort')).toBe('descending');

    header.querySelector('button')!.click();
    await fixture.whenStable();
    expect(names()).toEqual(['a', 'b']);
    expect(header.getAttribute('aria-sort')).toBe('ascending');
  });
});
