using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace u23525275_HW02.Models
{
    public class PetRecords
    {
        private Random rndGen = new Random();
        public List<Breed> Breeds { get; set; }
        public List<Image> Images { get; set; }

        public String GetImageOf(int PetID)
        {
            var results = Images.Where(img => img.BreedID == PetID).ToList();
            if (results.Count == 0)
            {
                return "";
            }
            return results[rndGen.Next(results.Count)].ImageRaw;
        }
    }
}