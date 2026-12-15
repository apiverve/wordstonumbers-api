using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.WordstoNumbers
{
    /// <summary>
    /// Query options for the Words to Numbers API
    /// </summary>
    public class WordstoNumbersQueryOptions
    {
        /// <summary>
        /// The words to convert to numbers, e.g. two hundred forty-five, minus seven, three point five, 2 million, twelve dollars and fifty cents, one and a half or nineteen eighty-four
        /// </summary>
        [JsonProperty("words")]
        public string Words { get; set; }
    }
}
