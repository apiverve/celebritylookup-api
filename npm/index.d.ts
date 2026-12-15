declare module '@apiverve/celebritylookup' {
  export interface celebritylookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface celebritylookupResponse {
    status: string;
    error: string | null;
    data: CelebrityLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface CelebrityLookupData {
      query:    null | string;
      count:    number | null;
      people:   Person[];
      dataAsOf: Date | null;
  }
  
  interface Person {
      id:           null | string;
      name:         null | string;
      description:  null | string;
      gender:       null | string;
      birthDate:    Date | null;
      birthPlace:   null | string;
      age:          number | null;
      isAlive:      boolean | null;
      deathDate:    null;
      ageAtDeath:   null;
      nationality:  (null | string)[];
      occupations:  (null | string)[];
      heightCM:     number | null;
      netWorthUsd:  number | null;
      netWorthYear: number | null;
      notableWorks: any[];
      awards:       (null | string)[];
      education:    (null | string)[];
      website:      null | string;
      alsoKnownAs:  any[];
  }

  export default class celebritylookupWrapper {
    constructor(options: celebritylookupOptions);

    execute(callback: (error: any, data: celebritylookupResponse | null) => void): Promise<celebritylookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: celebritylookupResponse | null) => void): Promise<celebritylookupResponse>;
    execute(query?: Record<string, any>): Promise<celebritylookupResponse>;
  }
}
