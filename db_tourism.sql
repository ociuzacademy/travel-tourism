-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: May 09, 2023 at 06:00 AM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_tourism`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add register', 7, 'add_register'),
(26, 'Can change register', 7, 'change_register'),
(27, 'Can delete register', 7, 'delete_register'),
(28, 'Can view register', 7, 'view_register'),
(29, 'Can add tb_register', 7, 'add_tb_register'),
(30, 'Can change tb_register', 7, 'change_tb_register'),
(31, 'Can delete tb_register', 7, 'delete_tb_register'),
(32, 'Can view tb_register', 7, 'view_tb_register'),
(33, 'Can add tb_admin', 8, 'add_tb_admin'),
(34, 'Can change tb_admin', 8, 'change_tb_admin'),
(35, 'Can delete tb_admin', 8, 'delete_tb_admin'),
(36, 'Can view tb_admin', 8, 'view_tb_admin'),
(37, 'Can add tb_category', 9, 'add_tb_category'),
(38, 'Can change tb_category', 9, 'change_tb_category'),
(39, 'Can delete tb_category', 9, 'delete_tb_category'),
(40, 'Can view tb_category', 9, 'view_tb_category'),
(41, 'Can add tb_ guide', 10, 'add_tb_guide'),
(42, 'Can change tb_ guide', 10, 'change_tb_guide'),
(43, 'Can delete tb_ guide', 10, 'delete_tb_guide'),
(44, 'Can view tb_ guide', 10, 'view_tb_guide'),
(45, 'Can add tb_doctorinfo', 11, 'add_tb_doctorinfo'),
(46, 'Can change tb_doctorinfo', 11, 'change_tb_doctorinfo'),
(47, 'Can delete tb_doctorinfo', 11, 'delete_tb_doctorinfo'),
(48, 'Can view tb_doctorinfo', 11, 'view_tb_doctorinfo'),
(49, 'Can add tb_hotelinfo', 12, 'add_tb_hotelinfo'),
(50, 'Can change tb_hotelinfo', 12, 'change_tb_hotelinfo'),
(51, 'Can delete tb_hotelinfo', 12, 'delete_tb_hotelinfo'),
(52, 'Can view tb_hotelinfo', 12, 'view_tb_hotelinfo'),
(53, 'Can add tb_resume', 13, 'add_tb_resume'),
(54, 'Can change tb_resume', 13, 'change_tb_resume'),
(55, 'Can delete tb_resume', 13, 'delete_tb_resume'),
(56, 'Can view tb_resume', 13, 'view_tb_resume'),
(57, 'Can add tb_package', 14, 'add_tb_package'),
(58, 'Can change tb_package', 14, 'change_tb_package'),
(59, 'Can delete tb_package', 14, 'delete_tb_package'),
(60, 'Can view tb_package', 14, 'view_tb_package'),
(61, 'Can add tb_feedback', 15, 'add_tb_feedback'),
(62, 'Can change tb_feedback', 15, 'change_tb_feedback'),
(63, 'Can delete tb_feedback', 15, 'delete_tb_feedback'),
(64, 'Can view tb_feedback', 15, 'view_tb_feedback'),
(65, 'Can add tb_question', 16, 'add_tb_question'),
(66, 'Can change tb_question', 16, 'change_tb_question'),
(67, 'Can delete tb_question', 16, 'delete_tb_question'),
(68, 'Can view tb_question', 16, 'view_tb_question'),
(69, 'Can add tb_blog', 17, 'add_tb_blog'),
(70, 'Can change tb_blog', 17, 'change_tb_blog'),
(71, 'Can delete tb_blog', 17, 'delete_tb_blog'),
(72, 'Can view tb_blog', 17, 'view_tb_blog'),
(73, 'Can add tb_contact', 18, 'add_tb_contact'),
(74, 'Can change tb_contact', 18, 'change_tb_contact'),
(75, 'Can delete tb_contact', 18, 'delete_tb_contact'),
(76, 'Can view tb_contact', 18, 'view_tb_contact'),
(77, 'Can add tb_booking', 19, 'add_tb_booking'),
(78, 'Can change tb_booking', 19, 'change_tb_booking'),
(79, 'Can delete tb_booking', 19, 'delete_tb_booking'),
(80, 'Can view tb_booking', 19, 'view_tb_booking');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(8, 'travelapp', 'tb_admin'),
(17, 'travelapp', 'tb_blog'),
(19, 'travelapp', 'tb_booking'),
(9, 'travelapp', 'tb_category'),
(18, 'travelapp', 'tb_contact'),
(11, 'travelapp', 'tb_doctorinfo'),
(15, 'travelapp', 'tb_feedback'),
(10, 'travelapp', 'tb_guide'),
(12, 'travelapp', 'tb_hotelinfo'),
(14, 'travelapp', 'tb_package'),
(16, 'travelapp', 'tb_question'),
(7, 'travelapp', 'tb_register'),
(13, 'travelapp', 'tb_resume');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2023-03-17 06:36:39.024517'),
(2, 'auth', '0001_initial', '2023-03-17 06:36:39.877522'),
(3, 'admin', '0001_initial', '2023-03-17 06:36:40.090674'),
(4, 'admin', '0002_logentry_remove_auto_add', '2023-03-17 06:36:40.110970'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2023-03-17 06:36:40.139411'),
(6, 'contenttypes', '0002_remove_content_type_name', '2023-03-17 06:36:40.233329'),
(7, 'auth', '0002_alter_permission_name_max_length', '2023-03-17 06:36:40.339149'),
(8, 'auth', '0003_alter_user_email_max_length', '2023-03-17 06:36:40.371691'),
(9, 'auth', '0004_alter_user_username_opts', '2023-03-17 06:36:40.376459'),
(10, 'auth', '0005_alter_user_last_login_null', '2023-03-17 06:36:40.451515'),
(11, 'auth', '0006_require_contenttypes_0002', '2023-03-17 06:36:40.465359'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2023-03-17 06:36:40.476940'),
(13, 'auth', '0008_alter_user_username_max_length', '2023-03-17 06:36:40.498789'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2023-03-17 06:36:40.540949'),
(15, 'auth', '0010_alter_group_name_max_length', '2023-03-17 06:36:40.562634'),
(16, 'auth', '0011_update_proxy_permissions', '2023-03-17 06:36:40.575709'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2023-03-17 06:36:40.600827'),
(18, 'sessions', '0001_initial', '2023-03-17 06:36:40.643627'),
(19, 'travelapp', '0001_initial', '2023-03-24 05:23:30.141709'),
(20, 'travelapp', '0002_rename_register_tb_register', '2023-03-24 05:38:43.344126'),
(21, 'travelapp', '0003_tb_admin', '2023-03-24 06:15:08.009636'),
(22, 'travelapp', '0004_tb_category', '2023-04-03 06:00:23.506652'),
(23, 'travelapp', '0005_alter_tb_category_decription', '2023-04-03 06:32:21.525052'),
(24, 'travelapp', '0006_tb_guide', '2023-04-03 10:51:10.145464'),
(25, 'travelapp', '0007_tb_doctorinfo', '2023-04-03 11:24:35.455096'),
(26, 'travelapp', '0008_tb_hotelinfo', '2023-04-04 04:25:32.865259'),
(27, 'travelapp', '0009_tb_resume', '2023-04-04 05:27:18.270092'),
(28, 'travelapp', '0010_tb_package', '2023-04-05 05:48:35.271419'),
(29, 'travelapp', '0011_tb_package_guide_id', '2023-04-05 06:39:09.309247'),
(30, 'travelapp', '0012_tb_feedback', '2023-04-24 04:41:25.266394'),
(31, 'travelapp', '0013_tb_question', '2023-04-24 06:10:07.033097'),
(32, 'travelapp', '0014_tb_question_reply', '2023-04-24 06:22:59.725331'),
(33, 'travelapp', '0015_tb_blog', '2023-04-29 05:07:49.566733'),
(34, 'travelapp', '0016_tb_feedback_guide', '2023-04-29 09:12:11.909631'),
(35, 'travelapp', '0017_tb_contact', '2023-04-29 09:49:36.446133'),
(36, 'travelapp', '0018_tb_booking', '2023-05-02 04:14:31.883425'),
(37, 'travelapp', '0019_tb_booking_trip_date', '2023-05-02 04:15:34.417727');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('1sszqsyha2ki3b5shrqybc2z6bu7ftuy', 'e30:1puTDH:GMbo0dKeLt95ekVjoT3dXvj-j9KvHY7G3CtwZDjTzy4', '2023-05-18 07:17:15.492898'),
('hb3v9p8eeyhiy33keqdp317etmuljlhr', 'eyJpZCI6MX0:1pjvCh:pCnyQqphGBkfcgs_6UPn-pqsb0pAEJ2YmGwn_hOm788', '2023-04-19 04:57:03.046750'),
('myoauwshyxl9okizr0k31zn4s2sp3nit', 'e30:1ptoDq:jYBo43nojNkO1l3pFN8CwpamhVAvRqQNv97DnTJWB9M', '2023-05-16 11:31:06.484308'),
('nbnlma746zqen0olav3nefvkhpc8qbuo', 'eyJpZCI6MX0:1pqnut:EByh1huD4JSW67bAuD2MfilSVnoq2aX_uHWewu2rE0k', '2023-05-08 04:35:07.389387'),
('pug7lm4lsao3addqnq6vthdbxvzg1qpe', 'eyJpZCI6MX0:1pjwLt:IrmBe2WUNPPrKN9msq-lY_xYT64qZsH-u_KsXltR1TQ', '2023-04-19 06:10:37.540466'),
('tkyccff10tj6okdwkujq67gaclihnd6k', 'eyJpZCI6Mn0:1pjYlT:2oSG-k21jqZjALNoaz66SnngVZt6v_F2nxff43fhVV0', '2023-04-18 04:59:27.795954'),
('ynqmmtsns066bzwpvdqy9i8cmu67uple', 'eyJpZCI6MX0:1pjCfM:RAC_fr9lzAZIw5r2JU0bd0DtSiJH3yx9Grf22ngGueI', '2023-04-17 05:23:40.484594');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_admin`
--

CREATE TABLE `travelapp_tb_admin` (
  `id` bigint(20) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Pswd` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_admin`
--

INSERT INTO `travelapp_tb_admin` (`id`, `Email`, `Pswd`) VALUES
(1, 'admin@gmail.com', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_blog`
--

CREATE TABLE `travelapp_tb_blog` (
  `id` bigint(20) NOT NULL,
  `img` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `description` varchar(500) NOT NULL,
  `status` varchar(100) NOT NULL,
  `user_id_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_blog`
--

INSERT INTO `travelapp_tb_blog` (`id`, `img`, `title`, `date`, `description`, `status`, `user_id_id`) VALUES
(1, 'blog/aa.jpg', 'travel', '2023-04-29 11:15:35.989108', 'good to see travel', 'pending', 1);

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_booking`
--

CREATE TABLE `travelapp_tb_booking` (
  `id` bigint(20) NOT NULL,
  `date` varchar(100) NOT NULL,
  `tot_price` varchar(100) NOT NULL,
  `no_person` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `package_id_id` bigint(20) DEFAULT NULL,
  `user_id_id` bigint(20) DEFAULT NULL,
  `trip_date` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_booking`
--

INSERT INTO `travelapp_tb_booking` (`id`, `date`, `tot_price`, `no_person`, `status`, `package_id_id`, `user_id_id`, `trip_date`) VALUES
(2, '2023-05-02', '5000', '2', 'reject', 1, 1, '2023-05-03'),
(3, '2023-05-02', '5000', '2', 'approved', 1, 1, '2023-05-03'),
(4, '2023-05-02', '5000', '2', 'pending', 1, 1, '2023-05-02');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_category`
--

CREATE TABLE `travelapp_tb_category` (
  `id` bigint(20) NOT NULL,
  `category` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  `decription` varchar(500) NOT NULL,
  `img` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_category`
--

INSERT INTO `travelapp_tb_category` (`id`, `category`, `location`, `decription`, `img`) VALUES
(1, 'shopping', 'Thrissur', 'more shopping areas', 'images/Untitled.png'),
(3, 'shopping', 'Kochi,kerala', 'more than 20 shops are available', 'images/aa_uJdC1JP.jpg'),
(4, 'walking street', 'ootty, vayanadu', 'walking street ', 'images/img1.jpg'),
(5, 'Adventure', 'Ittaly', 'adventure place to visit', 'images/g5.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_contact`
--

CREATE TABLE `travelapp_tb_contact` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `sub` varchar(100) NOT NULL,
  `msg` varchar(500) NOT NULL,
  `date` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_contact`
--

INSERT INTO `travelapp_tb_contact` (`id`, `name`, `email`, `sub`, `msg`, `date`) VALUES
(1, 'Alen', 'alen@gmail.com', 'Enquiry', 'how to work with you', '2023-04-29');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_doctorinfo`
--

CREATE TABLE `travelapp_tb_doctorinfo` (
  `id` bigint(20) NOT NULL,
  `doctor_name` varchar(100) NOT NULL,
  `department` varchar(100) NOT NULL,
  `doctor_phone` varchar(100) NOT NULL,
  `hospital_name` varchar(100) NOT NULL,
  `hospital_phone` varchar(500) NOT NULL,
  `hospital_addr` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_doctorinfo`
--

INSERT INTO `travelapp_tb_doctorinfo` (`id`, `doctor_name`, `department`, `doctor_phone`, `hospital_name`, `hospital_phone`, `hospital_addr`, `status`) VALUES
(1, 'kiran', 'heart specialist', '5656566566565', 'mission hospital', '086567565656', 'thrissur,kerala', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_feedback`
--

CREATE TABLE `travelapp_tb_feedback` (
  `id` bigint(20) NOT NULL,
  `feedback` varchar(100) NOT NULL,
  `date` varchar(100) NOT NULL,
  `user_id_id` bigint(20) DEFAULT NULL,
  `guide` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_feedback`
--

INSERT INTO `travelapp_tb_feedback` (`id`, `feedback`, `date`, `user_id_id`, `guide`) VALUES
(1, 'not good', '2023-04-24 10:15:51.772281', 1, ''),
(2, 'hghg', '2023-04-29', 1, 'amal@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_guide`
--

CREATE TABLE `travelapp_tb_guide` (
  `id` bigint(20) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Pswd` varchar(100) NOT NULL,
  `Phone` varchar(100) NOT NULL,
  `Address` varchar(500) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_guide`
--

INSERT INTO `travelapp_tb_guide` (`id`, `Name`, `Email`, `Pswd`, `Phone`, `Address`, `status`) VALUES
(1, 'amal', 'amal@gmail.com', '123', '9890999999', 'thrissur', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_hotelinfo`
--

CREATE TABLE `travelapp_tb_hotelinfo` (
  `id` bigint(20) NOT NULL,
  `hotel_name` varchar(100) NOT NULL,
  `hotel_addr` varchar(100) NOT NULL,
  `hotel_phone` varchar(100) NOT NULL,
  `hotel_country` varchar(100) NOT NULL,
  `hotel_state` varchar(500) NOT NULL,
  `hotel_email` varchar(500) NOT NULL,
  `hotel_website` varchar(500) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_hotelinfo`
--

INSERT INTO `travelapp_tb_hotelinfo` (`id`, `hotel_name`, `hotel_addr`, `hotel_phone`, `hotel_country`, `hotel_state`, `hotel_email`, `hotel_website`, `status`) VALUES
(1, 'Lakshya hotel', 'ghhghgh', '54545454545', 'Kerala', 'Thrissur', 'lakshyahotel@gmail.com', 'www.lakshyahotels.com', 'pending');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_package`
--

CREATE TABLE `travelapp_tb_package` (
  `id` bigint(20) NOT NULL,
  `package_name` varchar(100) NOT NULL,
  `location` varchar(100) NOT NULL,
  `days` varchar(100) NOT NULL,
  `amount` varchar(100) NOT NULL,
  `decription` varchar(500) NOT NULL,
  `img` varchar(100) NOT NULL,
  `offers` varchar(500) NOT NULL,
  `guide_id_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_package`
--

INSERT INTO `travelapp_tb_package` (`id`, `package_name`, `location`, `days`, `amount`, `decription`, `img`, `offers`, `guide_id_id`) VALUES
(1, 'vacation trip', 'ootty, vayanadu', '7', '2500 ', 'hgghgh', 'package/aa.jpg', 'ghhg', 1);

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_question`
--

CREATE TABLE `travelapp_tb_question` (
  `id` bigint(20) NOT NULL,
  `question` varchar(500) NOT NULL,
  `date` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `user_id_id` bigint(20) DEFAULT NULL,
  `reply` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_question`
--

INSERT INTO `travelapp_tb_question` (`id`, `question`, `date`, `status`, `user_id_id`, `reply`) VALUES
(1, 'why are you so bad?', '2023-04-24 11:48:50.598530', 'pending', 1, 'already it is'),
(2, 'how travel enjoy', '2023-04-29 14:00:51.857362', 'pending', 1, '');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_register`
--

CREATE TABLE `travelapp_tb_register` (
  `id` bigint(20) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Pswd` varchar(100) NOT NULL,
  `Phone` varchar(100) NOT NULL,
  `Address` varchar(500) NOT NULL,
  `Utype` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_register`
--

INSERT INTO `travelapp_tb_register` (`id`, `Name`, `Email`, `Pswd`, `Phone`, `Address`, `Utype`) VALUES
(1, 'appu', 'appu@gmail.com', '123', '98909000000', 'thrissur', 'user'),
(2, 'anu', 'anu@gmail.com', '123', '91233456', 'erhghj', 'job_seeker');

-- --------------------------------------------------------

--
-- Table structure for table `travelapp_tb_resume`
--

CREATE TABLE `travelapp_tb_resume` (
  `id` bigint(20) NOT NULL,
  `resume` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `jobseeker_id_id` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `travelapp_tb_resume`
--

INSERT INTO `travelapp_tb_resume` (`id`, `resume`, `status`, `jobseeker_id_id`) VALUES
(1, 'resume/Hse_Credentials.pdf', 'pending', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `travelapp_tb_admin`
--
ALTER TABLE `travelapp_tb_admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_blog`
--
ALTER TABLE `travelapp_tb_blog`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_blog_user_id_id_dedde260_fk_travelapp` (`user_id_id`);

--
-- Indexes for table `travelapp_tb_booking`
--
ALTER TABLE `travelapp_tb_booking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_booking_package_id_id_d23b4466_fk_travelapp` (`package_id_id`),
  ADD KEY `travelapp_tb_booking_user_id_id_639da8c4_fk_travelapp` (`user_id_id`);

--
-- Indexes for table `travelapp_tb_category`
--
ALTER TABLE `travelapp_tb_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_contact`
--
ALTER TABLE `travelapp_tb_contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_doctorinfo`
--
ALTER TABLE `travelapp_tb_doctorinfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_feedback`
--
ALTER TABLE `travelapp_tb_feedback`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_feedbac_user_id_id_4ba566e9_fk_travelapp` (`user_id_id`);

--
-- Indexes for table `travelapp_tb_guide`
--
ALTER TABLE `travelapp_tb_guide`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_hotelinfo`
--
ALTER TABLE `travelapp_tb_hotelinfo`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_package`
--
ALTER TABLE `travelapp_tb_package`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_package_guide_id_id_1ecc9c51_fk_travelapp` (`guide_id_id`);

--
-- Indexes for table `travelapp_tb_question`
--
ALTER TABLE `travelapp_tb_question`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_questio_user_id_id_5ac4ad10_fk_travelapp` (`user_id_id`);

--
-- Indexes for table `travelapp_tb_register`
--
ALTER TABLE `travelapp_tb_register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `travelapp_tb_resume`
--
ALTER TABLE `travelapp_tb_resume`
  ADD PRIMARY KEY (`id`),
  ADD KEY `travelapp_tb_resume_jobseeker_id_id_db39a71d_fk_travelapp` (`jobseeker_id_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `travelapp_tb_admin`
--
ALTER TABLE `travelapp_tb_admin`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_blog`
--
ALTER TABLE `travelapp_tb_blog`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `travelapp_tb_booking`
--
ALTER TABLE `travelapp_tb_booking`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `travelapp_tb_category`
--
ALTER TABLE `travelapp_tb_category`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `travelapp_tb_contact`
--
ALTER TABLE `travelapp_tb_contact`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_doctorinfo`
--
ALTER TABLE `travelapp_tb_doctorinfo`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_feedback`
--
ALTER TABLE `travelapp_tb_feedback`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `travelapp_tb_guide`
--
ALTER TABLE `travelapp_tb_guide`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_hotelinfo`
--
ALTER TABLE `travelapp_tb_hotelinfo`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_package`
--
ALTER TABLE `travelapp_tb_package`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `travelapp_tb_question`
--
ALTER TABLE `travelapp_tb_question`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `travelapp_tb_register`
--
ALTER TABLE `travelapp_tb_register`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `travelapp_tb_resume`
--
ALTER TABLE `travelapp_tb_resume`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `travelapp_tb_blog`
--
ALTER TABLE `travelapp_tb_blog`
  ADD CONSTRAINT `travelapp_tb_blog_user_id_id_dedde260_fk_travelapp` FOREIGN KEY (`user_id_id`) REFERENCES `travelapp_tb_register` (`id`);

--
-- Constraints for table `travelapp_tb_booking`
--
ALTER TABLE `travelapp_tb_booking`
  ADD CONSTRAINT `travelapp_tb_booking_package_id_id_d23b4466_fk_travelapp` FOREIGN KEY (`package_id_id`) REFERENCES `travelapp_tb_package` (`id`),
  ADD CONSTRAINT `travelapp_tb_booking_user_id_id_639da8c4_fk_travelapp` FOREIGN KEY (`user_id_id`) REFERENCES `travelapp_tb_register` (`id`);

--
-- Constraints for table `travelapp_tb_feedback`
--
ALTER TABLE `travelapp_tb_feedback`
  ADD CONSTRAINT `travelapp_tb_feedbac_user_id_id_4ba566e9_fk_travelapp` FOREIGN KEY (`user_id_id`) REFERENCES `travelapp_tb_register` (`id`);

--
-- Constraints for table `travelapp_tb_package`
--
ALTER TABLE `travelapp_tb_package`
  ADD CONSTRAINT `travelapp_tb_package_guide_id_id_1ecc9c51_fk_travelapp` FOREIGN KEY (`guide_id_id`) REFERENCES `travelapp_tb_guide` (`id`);

--
-- Constraints for table `travelapp_tb_question`
--
ALTER TABLE `travelapp_tb_question`
  ADD CONSTRAINT `travelapp_tb_questio_user_id_id_5ac4ad10_fk_travelapp` FOREIGN KEY (`user_id_id`) REFERENCES `travelapp_tb_register` (`id`);

--
-- Constraints for table `travelapp_tb_resume`
--
ALTER TABLE `travelapp_tb_resume`
  ADD CONSTRAINT `travelapp_tb_resume_jobseeker_id_id_db39a71d_fk_travelapp` FOREIGN KEY (`jobseeker_id_id`) REFERENCES `travelapp_tb_register` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
