using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace u23525275_HW02.Models
{
    public class Pet
    {
        public int PetID { get; set; }
        public String Name { get; set; }
        public String Gender { get; set; }
        public int Age { get; set; }
        public double Weight { get; set; }
        public string Animal { get; set; }
        public string Breed { get; set; }
        public string Location { get; set; }
        public String PetStory { get; set; }
        public string Owner { get; set; }
        public String PetStatus { get; set; }
    }
}