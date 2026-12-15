using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CelebrityLookup
{
    /// <summary>
    /// Query options for the Celebrity Lookup API
    /// </summary>
    public class CelebrityLookupQueryOptions
    {
        /// <summary>
        /// Name to search, e.g. Taylor Swift; stage names, aliases and surnames also match. Use name or id
        /// </summary>
        [JsonProperty("name")]
        public string Name { get; set; }

        /// <summary>
        /// APIVerve person id from an earlier response (the id field)
        /// </summary>
        [JsonProperty("id")]
        public string Id { get; set; }

        /// <summary>
        /// Maximum people to return for a name search (1-10)
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }
    }
}
