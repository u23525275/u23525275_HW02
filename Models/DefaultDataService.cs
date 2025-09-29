using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using System.Data.SqlClient;

namespace u23525275_HW02.Models
{
    public class DefaultDataService
    {
        private String ConnectionString = "Server=localhost\\SQLEXPRESS;Database=AdoptPets;Trusted_Connection=True;MultipleActiveResultSets=True;TrustServerCertificate=True";
        public List<Breed> GetAllBreeds()
        {
            var breeds = new List<Breed>();
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                string query = "SELECT BreedName FROM Breed";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    breeds.Add(new Breed { BreedName = reader["Breed"].ToString() });
                }
            }
            return breeds;
        }

        public List<Animal> GetAllAnimals()
        {
            var animals = new List<Animal>();
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                string query = "SELECT TypeName FROM PetType";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    animals.Add(new Animal { TypeName = reader["PetType"].ToString() });
                }
            }
            return animals;
        }

        public List<Area> GetAllLocations()
        {
            var areas = new List<Area>();
            using (SqlConnection con = new SqlConnection(ConnectionString))
            {
                string query = "SELECT LocationName FROM Area";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    areas.Add(new Area { LocationName = reader["Area"].ToString() });
                }
            }
            return areas;
        }
    }
}