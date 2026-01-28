/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 5.7.9 : Database - mockmate
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`mockmate` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `mockmate`;

/*Table structure for table `answer` */

DROP TABLE IF EXISTS `answer`;

CREATE TABLE `answer` (
  `answer_id` int(11) NOT NULL AUTO_INCREMENT,
  `question_id` int(11) DEFAULT NULL,
  `correct_answer` varchar(10000) DEFAULT NULL,
  `user_answer` varchar(10000) DEFAULT NULL,
  `score` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`answer_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

/*Data for the table `answer` */

insert  into `answer`(`answer_id`,`question_id`,`correct_answer`,`user_answer`,`score`) values 
(1,1,'return a + b \n```',' Some.','0'),
(2,2,'`<class \'float\'>` because dividing integers in Python produces a floating-point result.',NULL,NULL),
(3,3,'String; Python\'s `+` operator performs string concatenation when operands are strings.',NULL,NULL),
(4,4,'`==` compares values, while `is` compares object identities (memory addresses).',NULL,NULL),
(5,5,'`list(range(3))` returns a list containing the integers 0, 1, and 2.',NULL,NULL),
(6,6,'`my_list[1]` accesses the second element (index 1), returning `2`.',NULL,NULL),
(7,7,'```python\ngreeting = \"Hello, world!\" \n```',NULL,NULL),
(8,8,'`32` is printed; string concatenation occurs after type conversion of `x[1]` to a string.',NULL,NULL),
(9,9,'`==` checks for loose equality (type coercion allowed), while `===` checks for strict equality (no type coercion).',' Assignment and. Compare.','0'),
(10,10,'The `DOCTYPE` declaration tells the browser which HTML version is being used.',' No elimination.','0'),
(11,11,'`box-sizing` controls whether an element\'s total width/height includes padding and border.',NULL,NULL),
(12,12,'`null` represents the intentional absence of a value, while `undefined` means a variable has been declared but not assigned a value.',NULL,NULL),
(13,13,'`innerHTML` sets/gets HTML content, parsing it; `textContent` sets/gets plain text content, ignoring HTML tags.',NULL,NULL),
(14,14,'A client sends a request message to a server, which responds with a message containing the requested data or an error code.',NULL,NULL),
(15,15,'The browser parses HTML structure, applies CSS styling, and executes JavaScript to dynamically build and display the webpage.',NULL,NULL);

/*Table structure for table `complaint` */

DROP TABLE IF EXISTS `complaint`;

CREATE TABLE `complaint` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) DEFAULT NULL,
  `complaint` varchar(200) DEFAULT NULL,
  `date` varchar(50) DEFAULT NULL,
  `reply` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`complaint_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1;

/*Data for the table `complaint` */

insert  into `complaint`(`complaint_id`,`sender_id`,`complaint`,`date`,`reply`) values 
(1,2,'More time to load pages','2025-01-02 23:37:58','We will look into it'),
(2,2,'Showing warning message','2025-01-02 23:38:35','pending'),
(3,3,'server pro','2025-01-03 15:14:33','pending'),
(4,6,'network','2025-01-11 16:21:07','pending');

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  `usertype` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

/*Data for the table `login` */

insert  into `login`(`login_id`,`username`,`password`,`usertype`) values 
(1,'admin','admin','admin'),
(2,'rono','Ronald@2024','user'),
(3,'angila','angila@55','user'),
(4,'adithya','adi123','user'),
(10,'anna','anna123','user'),
(5,'mouna','M1234567','user');

/*Table structure for table `notification` */

DROP TABLE IF EXISTS `notification`;

CREATE TABLE `notification` (
  `notification_id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `description` varchar(200) DEFAULT NULL,
  `date_time` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`notification_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `notification` */

insert  into `notification`(`notification_id`,`title`,`description`,`date_time`) values 
(1,'UPDATES','New Updation Coming','2025-01-02 23:59:11'),
(2,'Website not reloading','Server issues ','2025-01-03 00:00:22');

/*Table structure for table `question` */

DROP TABLE IF EXISTS `question`;

CREATE TABLE `question` (
  `question_id` int(11) NOT NULL AUTO_INCREMENT,
  `question_text` varchar(10000) DEFAULT NULL,
  `role_id` int(11) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `date` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`question_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;

/*Data for the table `question` */

insert  into `question`(`question_id`,`question_text`,`role_id`,`user_id`,`date`) values 
(1,'Write a function that takes two integers and returns their sum.',1,7,'2025-01-23'),
(2,'What will `print(type(5/2))` output?',1,7,'2025-01-23'),
(3,'What data type results from concatenating \"3\" + \"5\" in Python?',1,7,'2025-01-23'),
(4,'Explain the difference between `==` and `is` in Python.',1,7,'2025-01-23'),
(5,'What does `list(range(3))` return?',1,7,'2025-01-23'),
(6,'Given a list `my_list = [1, 2, 3]`, what is the result of `my_list[1]`?',1,7,'2025-01-23'),
(7,'Write a Python statement that assigns the string \"Hello, world!\" to a variable named `greeting`.',1,7,'2025-01-23'),
(8,'Given a list `x = [1,2,\"3\",4]`, what is the output of `print(x[2] + str(x[1]))`?',1,7,'2025-01-23'),
(9,'Explain the difference between `==` and `===` in JavaScript.',4,7,'2025-01-23'),
(10,'Describe the purpose of the `DOCTYPE` declaration in HTML.',4,7,'2025-01-23'),
(11,'How does CSS\'s `box-sizing` property affect an element\'s total width and height?',4,7,'2025-01-23'),
(12,'What does `null` represent in JavaScript, and how does it differ from `undefined`?',4,7,'2025-01-23'),
(13,'What is the difference between `innerHTML` and `textContent` in JavaScript?',4,7,'2025-01-23'),
(14,'Explain how HTTP requests work at a high level.',4,7,'2025-01-23'),
(15,'Explain how a browser renders a webpage from HTML, CSS, and JavaScript.',4,7,'2025-01-23');

/*Table structure for table `roles` */

DROP TABLE IF EXISTS `roles`;

CREATE TABLE `roles` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `roles` */

insert  into `roles`(`role_id`,`role_name`) values 
(1,'Python Beginner'),
(2,'Database Administrator'),
(3,'Data Entry Clerk'),
(4,'Web Developer'),
(5,'Java Beginner');

/*Table structure for table `user` */

DROP TABLE IF EXISTS `user`;

CREATE TABLE `user` (
  `user_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `fname` varchar(50) DEFAULT NULL,
  `lname` varchar(50) DEFAULT NULL,
  `place` varchar(50) DEFAULT NULL,
  `phone` varchar(50) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `qualification` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1;

/*Data for the table `user` */

insert  into `user`(`user_id`,`login_id`,`fname`,`lname`,`place`,`phone`,`email`,`qualification`) values 
(1,2,'Ronald','Jose','thrissur','9495645403','angila@gmail.com','qibdhueh'),
(2,3,'Angila','Maria','Thrissur','9495645403','angila@gmail.com','BSC CS'),
(3,4,'Adithya','sunilkumar','Thrissur','9846023434','adi@gmail.com','bsc'),
(4,5,'Mouna','Das','Thrissur','8907564321','mouna@gmail.com','MCA'),
(7,10,'Anna','Maria','Thrissur','2345678901','anna@gmail.com','MCA');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
