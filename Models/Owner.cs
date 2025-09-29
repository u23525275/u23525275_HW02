using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Mvc;

namespace u23525275_HW02.Models
{
    public class Owner : Controller
    {
        public int OwnerID { get; set; }
        public String FullName { get; set; }
        public string Phone { get; set; }
    }
}