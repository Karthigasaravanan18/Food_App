package com.tap.utility;

import java.util.List;
import java.util.Scanner;

import com.tap.DAOIMP.MenuDAOImpl;
import com.tap.DAOIMP.RestaurantDAOImpl;
import com.tap.DAOIMP.userDAOIMP;
import com.tap.Model.Menu;
import com.tap.Model.Restaurant;
import com.tap.Model.user;

public class Launch {

    public static void main(String[] args) {

        Scanner sc = new Scanner(System.in);

        userDAOIMP udao = new userDAOIMP();
        RestaurantDAOImpl rdao = new RestaurantDAOImpl();
        MenuDAOImpl mdao = new MenuDAOImpl();

        while (true) {

            System.out.println("\n========= FOOD APP =========");

            System.out.println("1. Add User");
            System.out.println("2. Get User");
            System.out.println("3. Show All Users");

            System.out.println("4. Add Restaurant");
            System.out.println("5. Get Restaurant");
            System.out.println("6. Show All Restaurants");

            System.out.println("7. Add Menu");
            System.out.println("8. Get Menu");
            System.out.println("9. Show All Menus");

            System.out.println("10. Exit");

            System.out.println("Enter Choice:");

            int choice = sc.nextInt();

            switch (choice) {

            // ================= USER =================

            case 1:

                System.out.println("Enter userName:");
                String username = sc.next();

                System.out.println("Enter password:");
                String password = sc.next();

                System.out.println("Enter email:");
                String email = sc.next();

                System.out.println("Enter address:");
                String address = sc.next();

                System.out.println("Enter role:");
                String role = sc.next();

                user u = new user(
                        username,
                        password,
                        email,
                        address,
                        role
                );

                int x = udao.addUser(u);

                if (x > 0) {

                    System.out.println("User Added");
                }
                else {

                    System.out.println("Failed");
                }

                break;

            case 2:

                System.out.println("Enter User ID:");

                int uid = sc.nextInt();

                user user1 = udao.getUser(uid);

                if(user1 != null) {

                    System.out.println(user1);
                }
                else {

                    System.out.println("User Not Found");
                }

                break;

            case 3:

                List<user> users = udao.getAllUsers();

                for(user us : users) {

                    System.out.println(us);
                }

                break;

            // ================= RESTAURANT =================

            case 4:

                System.out.println("Enter Restaurant Name:");
                String name = sc.next();

                System.out.println("Enter Cuisine Type:");
                String cuisine = sc.next();

                System.out.println("Enter Delivery Time:");
                int deliveryTime = sc.nextInt();

                System.out.println("Enter Address:");
                String raddress = sc.next();

                System.out.println("Enter Rating:");
                double rating = sc.nextDouble();

                System.out.println("Is Restaurant Active (true/false):");
                boolean active = sc.nextBoolean();

                System.out.println("Enter Image Path:");
                String rimage = sc.next();

                Restaurant r = new Restaurant(
                        0,
                        name,
                        cuisine,
                        deliveryTime,
                        raddress,
                        rating,
                        active,
                        rimage
                );

                int y = rdao.addRestaurant(r);

                if(y > 0) {

                    System.out.println("Restaurant Added");
                }
                else {

                    System.out.println("Failed");
                }

                break;

            case 5:

                System.out.println("Enter Restaurant ID:");

                int rid = sc.nextInt();

                Restaurant r1 = rdao.getRestaurant(rid);

                if(r1 != null) {

                    System.out.println(r1);
                }
                else {

                    System.out.println("Restaurant Not Found");
                }

                break;

            case 6:

                List<Restaurant> restaurants =
                        rdao.getAllRestaurants();

                for(Restaurant res : restaurants) {

                    System.out.println(res);
                }

                break;

            // ================= MENU =================

            case 7:

                System.out.println("Enter Restaurant ID:");
                int restaurantId = sc.nextInt();

                System.out.println("Enter Item Name:");
                String itemName = sc.next();

                System.out.println("Enter Description:");
                String description = sc.next();

                System.out.println("Enter Price:");
                double price = sc.nextDouble();

                System.out.println("Is Available (true/false):");
                boolean available = sc.nextBoolean();

                System.out.println("Enter Image Path:");
                String mimage = sc.next();

                Menu menu = new Menu(
                        restaurantId,
                        itemName,
                        description,
                        price,
                        available,
                        mimage
                );

                int z = mdao.addMenu(menu);

                if(z > 0) {

                    System.out.println("Menu Added");
                }
                else {

                    System.out.println("Failed");
                }

                break;

            case 8:

                System.out.println("Enter Menu ID:");

                int mid = sc.nextInt();

                Menu m1 = mdao.getMenu(mid);

                if(m1 != null) {

                    System.out.println(m1);
                }
                else {

                    System.out.println("Menu Not Found");
                }

                break;

            case 9:

                List<Menu> menus = mdao.getAllMenus();

                for(Menu mn : menus) {

                    System.out.println(mn);
                }

                break;

            // ================= EXIT =================

            case 10:

                System.out.println("Thank You");

                sc.close();

                System.exit(0);

                break;

            default:

                System.out.println("Invalid Choice");
            }
        }
    }
}
