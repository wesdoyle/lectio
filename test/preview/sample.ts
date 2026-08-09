// Field notes: a small sample for previewing lectio.

interface Note {
  readonly id: number;
  body: string;
  tags: string[];
  starred?: boolean;
}

type Filter = (note: Note) => boolean;

const MAX_NOTES = 200;

export class Notebook {
  private notes: Note[] = [];

  add(body: string, tags: string[] = []): Note {
    if (this.notes.length >= MAX_NOTES) {
      throw new Error(`notebook full (${MAX_NOTES})`);
    }
    const note: Note = { id: this.notes.length + 1, body, tags };
    this.notes.push(note);
    return note;
  }

  find(filter: Filter): Note[] {
    return this.notes.filter(filter);
  }

  get starredCount(): number {
    return this.notes.filter((n) => n.starred ?? false).length;
  }
}

export const byTag =
  (tag: string): Filter =>
  (note) =>
    note.tags.includes(tag);
