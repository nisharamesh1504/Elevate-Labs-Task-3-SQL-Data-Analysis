-- Olist real data: 50 randomly sampled orders with items and payments (seed 42).

-- Selected columns only. MySQL setup.

DROP TABLE IF EXISTS payments;

DROP TABLE IF EXISTS order_items;

DROP TABLE IF EXISTS orders;

DROP TABLE IF EXISTS products;

DROP TABLE IF EXISTS category_translation;

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id VARCHAR(32) PRIMARY KEY,
  customer_unique_id VARCHAR(32),
  customer_city VARCHAR(100),
  customer_state CHAR(2)
);

INSERT INTO customers (customer_id, customer_unique_id, customer_city, customer_state) VALUES
('e8299043927a80150a49daed412b9ac9', 'f89975ead9cb56a850cb9664e7cf881d', 'petropolis', 'RJ'),
('89c85c6028bef4a62418ce026c9caf3c', 'ac153167ab6f04e46a986df3afcdbd13', 'sao paulo', 'SP'),
('49919872da0015df0976c8783cc00cde', 'c4e759011935f3bafa32e18fad96d7c1', 'franco da rocha', 'SP'),
('5e802d53b291e129b462409e56402786', '18487b1864e346cdfac83d441d8f43a0', 'petrolandia', 'PE'),
('302b06db224fdf184b7815e96b72d9bc', '54b670454d07c49747954868ee162ec7', 'aquidaba', 'SE'),
('4bfd77e89f8aa644e6d2b7de26ebcde6', 'd37787c843194ae27d979d085958224e', 'brasilia', 'DF'),
('b21a7906cbe11eb7501347233fa7bc7a', 'd1541e53e28ec66ee0059fb085628f0b', 'sao vicente', 'SP'),
('87625e615967355b18866bfd41894377', 'aa7d65c5fe2077f8939817d6e0b4f3da', 'lagoa santa', 'MG'),
('e625f68cfc5ace3c29268bbda6328ae3', '219e17c492a20599578c4f0f3a5cec06', 'rio de janeiro', 'RJ'),
('eb0f82d3736ca2bd8ec20d1be9163a66', 'be5dff27b5167beccf3d9dd51e43005d', 'rio de janeiro', 'RJ'),
('d3dbc41e6eaa97ba63d3d18a3860cba1', '6c57407371aad97722d7b24900e55923', 'colorado do oeste', 'RO'),
('8625add91cf6b981e6fac5cd0b5d733e', 'bb35291ced41cfff00e819077c4d9924', 'sao paulo', 'SP'),
('56521fe800b09bd2b9803bd47858e11b', '17b5baf3d8ca44fc7c8e2456de80c075', 'taubate', 'SP'),
('31d8da0f80697e347d7fcf21eac83d3d', '49dfc82e98da68298ca09bd394c08e7f', 'salvador', 'BA'),
('4bcc54d7aaf19f0ab804101e8aab291d', '5c00e849b56a56ea31560d5d66f933e9', 'rio de janeiro', 'RJ'),
('5bf143555767db1b0db20d44a043c76d', '22a2429023380f4ece624464ecc724c1', 'valinhos', 'SP'),
('9e5336e351aa9e91f0be9f38f189d097', 'e09cb1f5fa66176de2bba83e6a74de84', 'salvador', 'BA'),
('ee14f905f8bfaf6d2f0653202d13bb43', '6d74740d498504341df1e7f104daebf0', 'mata de sao joao', 'BA'),
('fd7b70ad4f8576a3c21f1c1bb304015d', 'c76dbe63126a89c815fe9716acfdb4a1', 'cascavel', 'PR'),
('5b8e049fbfe38e8fbf483c7db46ae8b5', '6713da729de7d22c5f3fb59d9fb4c78f', 'vera cruz', 'RS'),
('4bc8f7a705444a6eea9eee3dd8b9102c', 'fe8d391d6d52830a3299805d3fd5a0a2', 'hortolandia', 'SP'),
('14c1e4101ca2dc7dbf876d9c9e6b11a6', '7eb01c1ef439cd15ed3a4cc601d15dd8', 'ribeirao preto', 'SP'),
('97e451a140faf5f6c398d22d62f291ee', '4d72bfdc6c5442aa9c88a833bdc2b681', 'sao paulo', 'SP'),
('28b5e91436f06a375a7b4723af02d2fe', 'b20d2b3318856446840d061ad6582893', 'sao paulo', 'SP'),
('83b44ab8fd0cd5efb1b122b2a3bcd0ce', '5448fb61e525231e03356fb5769b9820', 'paulo afonso', 'BA'),
('ce92916d7311f8b3b9e001361d02068a', 'e243299898defc77002df4a5e3c31b4d', 'palmas', 'TO'),
('fc291b11a48cdc95783fa95cdc4d6286', 'a918cb24d1e85182ffa5200ea39efbef', 'uberaba', 'MG'),
('c85bb283fa5d77323cdbeb754b936e99', '790a085b80b0152b8e6fbe160e4d3326', 'itajuba', 'MG'),
('a2ddbf4db9d0f1bb35918b4d567f1705', 'd5c9515a662f5a58070f1861f9a38e85', 'sorocaba', 'SP'),
('bc12c0a740d705dbe4bc7e1464fbd970', 'a84aef39a04e5f69d51765a8a7e6a597', 'brasilia', 'DF'),
('11f80f375a9a1438afcdba2e501750f1', '26c79a4a3291e9f6fc3624846af7b544', 'sao paulo', 'SP'),
('4f88e94ab992ddf656d58ed3c10360b9', 'f72119f1bc46f7a0d23837aacff50fdd', 'bacabal', 'MA'),
('9038e96519dbd57f22235e0b79e1099f', '80097d5328551b116dd367631841f79b', 'sao bernardo do campo', 'SP'),
('2d2572843074b4bc41daa7285f538439', '0aef107040099c08391f73e81821bbac', 'barra do corda', 'MA'),
('9241bfb421181890a101d73b8c6b95f4', '3ca6405c95cbb86f2d01dfa86d5ae5b9', 'cubatao', 'SP'),
('cc1dba5fd468eaba5fc87e9a44ffa570', '0ba3eb57cd08a0f27f3a9a2955c36022', 'rio de janeiro', 'RJ'),
('f1847e1108766f3e77e212b82d2909e0', '07419d54dffccb90ca99b24abe65e5fc', 'sao paulo', 'SP'),
('189126a15eeb07b4674a81048ff48071', '680ca35cabf1bf499f57eb42fa15f175', 'barueri', 'SP'),
('79bb38211c0224e3862991d3557a5828', '970496f821706156cc723e56404f3eeb', 'brasilia', 'DF'),
('0ef6c3eb9b6225c4e6e938b4d1016713', '4d7e6ee77e984de7603341c14791676c', 'osasco', 'SP'),
('d0de9a1f4f99b1ef24d62e647e0e2320', '339f34206b47320a2fce8cb2197e13cb', 'brasilia', 'DF'),
('ffc261b1c1e12a951ee0fc9d27463d3d', '161a05ac5d836586e915d1c3840f7ec3', 'francisco morato', 'SP'),
('032dfaf8831a5caba16aad65f1b1402b', 'ccf02f942808f0dc5ff1be1bd5298318', 'rio de janeiro', 'RJ'),
('7c19c4f65e4cc127df40bee5c38cc0fa', 'e9456f70449cf181349b1bc9262530db', 'santos', 'SP'),
('b01a719a8ded8e727b7f6ab38e0df273', 'a10ebff5171e4fbd99d9c92c8ed4bf8e', 'goiania', 'GO'),
('d2815a06e5b96751f1ebc04d6ae75fca', 'e5535f0b3bd13a577b26dab17ed44a0f', 'cuiaba', 'MT'),
('c54724802874343ade44ba9e89f5d6d6', 'ecb12d670b10e511edd56ecda04c7314', 'caieiras', 'SP'),
('571f6f28fb074b6b25fe0b1f0cec0f74', 'abfa61239fc06cc990ef8194ef2aac43', 'itajai', 'SC'),
('a8fcf3c59c8a2f8f63406e1404dea784', 'a623a949a9b3e39abe7a41e3b120d7d6', 'sao paulo', 'SP'),
('9fb22afe5a91a9c5f42a502ac18cb629', '41a147dd6ddffcef63d74c6b0d5311ad', 'sao leopoldo', 'RS');

CREATE TABLE category_translation (
  product_category_name VARCHAR(100) PRIMARY KEY,
  product_category_name_english VARCHAR(100)
);

INSERT INTO category_translation (product_category_name, product_category_name_english) VALUES
('beleza_saude', 'health_beauty'),
('informatica_acessorios', 'computers_accessories'),
('automotivo', 'auto'),
('cama_mesa_banho', 'bed_bath_table'),
('esporte_lazer', 'sports_leisure'),
('perfumaria', 'perfumery'),
('utilidades_domesticas', 'housewares'),
('telefonia', 'telephony'),
('bebes', 'baby'),
('papelaria', 'stationery'),
('brinquedos', 'toys'),
('ferramentas_jardim', 'garden_tools'),
('fashion_bolsas_e_acessorios', 'fashion_bags_accessories'),
('eletroportateis', 'small_appliances'),
('consoles_games', 'consoles_games'),
('cool_stuff', 'cool_stuff'),
('malas_acessorios', 'luggage_accessories'),
('moveis_escritorio', 'office_furniture'),
('eletronicos', 'electronics'),
('eletrodomesticos', 'home_appliances'),
('moveis_sala', 'furniture_living_room'),
('artes', 'art');

CREATE TABLE products (
  product_id VARCHAR(32) PRIMARY KEY,
  product_category_name VARCHAR(100),
  product_weight_g INT
);

INSERT INTO products (product_id, product_category_name, product_weight_g) VALUES
('67bea89008edcb996cfe4e3d062b62a8', 'utilidades_domesticas', 1200.0),
('c47d256557f7fa30144ecea5722eebc2', 'papelaria', 8350.0),
('c7e02747ef9366a4fb7f4ac4fd261c36', 'informatica_acessorios', 900.0),
('11e70144cff3fcf2bb31adf12b91178c', 'cama_mesa_banho', 900.0),
('f422d0d9f8b5f7c27289382b14b61248', 'brinquedos', 1800.0),
('2028bf1b01cafb2d2b1901fca4083222', 'perfumaria', 250.0),
('3625fbaf8284047185fb0351f2f84ae3', 'esporte_lazer', 1600.0),
('e06ff9a961edac4a89f5451882861adf', 'utilidades_domesticas', 800.0),
('4298b7e67dc399c200662b569563a2b2', 'informatica_acessorios', 200.0),
('23318fc7dadffdde2b4ebf8dadefcf68', 'moveis_sala', 3300.0),
('2776dfdf555739816e6987a1f00e9224', 'esporte_lazer', 2650.0),
('f264c1d9b20b5e4a340254d0405e613b', 'cool_stuff', 1050.0),
('6b00cb3fe05c73d0acef3fd949a34c0f', 'brinquedos', 200.0),
('5688e01178de72fdee95d7d456d387fd', 'informatica_acessorios', 150.0),
('5ad98f070157eeb5bb577282dd1a7f06', 'eletronicos', 2150.0),
('2ec8497962cc5f7730756635a5cbbf16', 'ferramentas_jardim', 1100.0),
('3c59055b72a9160589590ca99611487e', NULL, 150.0),
('9e0873e9ac04b12f282b81af5daebd2e', 'ferramentas_jardim', 2825.0),
('208e1df130afb08c59c387b356bc149a', 'moveis_escritorio', 7000.0),
('422879e10f46682990de24d770e7f83d', 'ferramentas_jardim', 1550.0),
('5dd8e8df9f408e7b2feb9bfd44c6f011', 'malas_acessorios', 950.0),
('9824c8a777b0a6ec687de43501ba3aba', 'eletroportateis', 1850.0),
('8cc939634b5bc1029a1aa5fe945b8666', 'esporte_lazer', 667.0),
('152fb81ee80836f3a26b06fa79a6749d', 'automotivo', 350.0),
('e7cc48a9daff5436f63d3aad9426f28b', 'telefonia', 700.0),
('dc5fd9c9989813f354c865854be80178', 'informatica_acessorios', 125.0),
('af0a917aec9cea3b353ece61a8825326', 'cama_mesa_banho', 1200.0),
('d34ec3c23c142291062f958688a1b41c', 'malas_acessorios', 1050.0),
('88c20c5a22f2ca169af8cfc2df00a7a2', 'esporte_lazer', 500.0),
('bb50f2e236e5eea0100680137654686c', 'beleza_saude', 400.0),
('94475071013412139f862c0bd7e3bb37', 'papelaria', 317.0),
('a755921e6627c919c9693f6b34884767', 'cama_mesa_banho', 1200.0),
('f71e07cf6e6d621aef3ff698bc4f2819', 'telefonia', 50.0),
('f20135d2d37130bbd6a2a9fa2e501e8f', 'artes', 350.0),
('8562e2c780a345b609e1b802d7e3e4ae', 'cama_mesa_banho', 1100.0),
('7340a3839a1de1e99d149b8cf052a2ec', 'cama_mesa_banho', 800.0),
('0705b33fb285827a578fce4899f1b921', 'esporte_lazer', 400.0),
('261dc97192b478e60fd1318cd0650618', 'utilidades_domesticas', 1200.0),
('6e8d2a5a16437217f5ad2706ce6550b3', 'bebes', 700.0),
('a9f480bfc49f0b85e8394e1cdf685b4e', 'brinquedos', 5700.0),
('2174a02a3c42e648e408c9b3505c54d3', 'esporte_lazer', 12250.0),
('0c79aab7a6a2449f932887fb3c8d0127', 'automotivo', 250.0),
('c48c077b8b116d8da988077363070d9b', 'cool_stuff', 767.0),
('d017a2151d543a9885604dc62a3d9dcc', 'fashion_bolsas_e_acessorios', 250.0),
('7efc9c66bf68e3026c7846b0ec3e8682', 'beleza_saude', 350.0),
('5acad00c7ade065caf69af710c0bdd0c', 'eletrodomesticos', 150.0),
('5a848e4ab52fd5445cdc07aab1c40e48', NULL, 400.0),
('94eecc7cef7bc0bb31e2c26526efdd0a', 'utilidades_domesticas', 6050.0),
('8086f94038559ec291bdf9f16172e86b', 'eletrodomesticos', 350.0),
('f731f8587d4088c174397e010cf892a9', 'perfumaria', 375.0),
('fc0234a0ca2e8c140d56247254f8e618', 'cool_stuff', 1000.0),
('7763c967c82c3f53fd256b1c786cd363', 'consoles_games', 425.0);

CREATE TABLE orders (
  order_id VARCHAR(32) PRIMARY KEY,
  customer_id VARCHAR(32),
  order_status VARCHAR(30),
  order_purchase_timestamp DATETIME,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders (order_id, customer_id, order_status, order_purchase_timestamp) VALUES
('fe9ff842f65047f5a82c48905a18cc98', 'f1847e1108766f3e77e212b82d2909e0', 'delivered', '2017-02-01 15:25:47'),
('18eb75d1fa1fc1168de2bb0c4aa6dfd6', 'd3dbc41e6eaa97ba63d3d18a3860cba1', 'delivered', '2017-02-07 15:46:30'),
('b1498d9178bbadef1684ec3c4413cd31', 'ffc261b1c1e12a951ee0fc9d27463d3d', 'delivered', '2017-02-21 16:17:51'),
('2edc2a8fcbfceea30b10f1a27c5e4b10', '9241bfb421181890a101d73b8c6b95f4', 'delivered', '2017-03-21 21:14:13'),
('a48666b91822bf899e34f73323d5dc37', 'bc12c0a740d705dbe4bc7e1464fbd970', 'delivered', '2017-03-30 14:31:28'),
('ac93f3268c252129f7561fdaea567c6b', '5bf143555767db1b0db20d44a043c76d', 'delivered', '2017-04-22 22:02:17'),
('300acffc653419f09eea9de45afa0460', '302b06db224fdf184b7815e96b72d9bc', 'delivered', '2017-05-05 21:35:52'),
('17e6035d2c8a3c133174ada65347a2e4', 'e625f68cfc5ace3c29268bbda6328ae3', 'delivered', '2017-05-06 15:00:57'),
('7ced17eac048bb56b535174eae0bcb7d', 'c85bb283fa5d77323cdbeb754b936e99', 'delivered', '2017-05-06 17:47:06'),
('7b3dfd5f6a78e3b430e083bf1a909da0', '9fb22afe5a91a9c5f42a502ac18cb629', 'delivered', '2017-05-08 22:39:37'),
('2dad641c35a02f34b17ed17a7e2c1d0b', '5b8e049fbfe38e8fbf483c7db46ae8b5', 'delivered', '2017-05-30 13:20:33'),
('de9330ec1dd0af0751b5c24b612917d0', '189126a15eeb07b4674a81048ff48071', 'delivered', '2017-05-30 22:47:35'),
('6054edadd122478439d42520ff966ebb', '4bc8f7a705444a6eea9eee3dd8b9102c', 'delivered', '2017-06-12 21:32:57'),
('5412783dbeb40c1f689f31da23f7c38b', '032dfaf8831a5caba16aad65f1b1402b', 'delivered', '2017-06-14 09:15:07'),
('5cfaa2e60887ab4aed7d4e637efe2156', 'fd7b70ad4f8576a3c21f1c1bb304015d', 'delivered', '2017-06-22 19:08:00'),
('9e89b029e7fb38004f9e2d3b4055610e', 'ee14f905f8bfaf6d2f0653202d13bb43', 'delivered', '2017-07-11 17:30:25'),
('b124d85cd6e55467812fa1bab3dce946', '11f80f375a9a1438afcdba2e501750f1', 'delivered', '2017-07-17 20:30:21'),
('76a144984e527482dad02200366231c1', 'fc291b11a48cdc95783fa95cdc4d6286', 'delivered', '2017-08-09 23:09:39'),
('661db6fa562954c6c672ee765c51a014', 'cc1dba5fd468eaba5fc87e9a44ffa570', 'delivered', '2017-08-22 14:16:04'),
('5b87678fe5651f0c1e5ee9bb16108947', '49919872da0015df0976c8783cc00cde', 'delivered', '2017-09-03 18:39:52'),
('06b29dbcb820a53c15525933a91ada27', '0ef6c3eb9b6225c4e6e938b4d1016713', 'delivered', '2017-10-16 22:33:02'),
('338fbd3c36de682efeb03bf89d62ae95', 'c54724802874343ade44ba9e89f5d6d6', 'delivered', '2017-11-20 23:27:27'),
('52ed4ea43ae701531f7a3a18b16783f8', '8625add91cf6b981e6fac5cd0b5d733e', 'delivered', '2017-11-21 09:56:24'),
('613d338b0c2fb3b1dd0a73d6f3bfbdcc', 'b21a7906cbe11eb7501347233fa7bc7a', 'delivered', '2018-01-09 14:39:23'),
('180956bcbdf2ff42e547ec8dec11ed1f', '2d2572843074b4bc41daa7285f538439', 'delivered', '2018-01-09 15:55:38'),
('378895a1dc15cc571051e1b1c2e0c27d', '5e802d53b291e129b462409e56402786', 'delivered', '2018-02-15 18:51:20'),
('c5b859a429fc1d63c1444ad6a7a52d27', '83b44ab8fd0cd5efb1b122b2a3bcd0ce', 'delivered', '2018-03-02 20:04:19'),
('a4887ea2ccd5e37945934525a9939e9c', 'a2ddbf4db9d0f1bb35918b4d567f1705', 'delivered', '2018-03-31 14:12:29'),
('47f545499e9ca5a70d3ec65e4e70adfd', 'a8fcf3c59c8a2f8f63406e1404dea784', 'delivered', '2018-04-07 18:25:28'),
('bb1af69d9c3122c683d442d8af845410', '89c85c6028bef4a62418ce026c9caf3c', 'delivered', '2018-04-11 14:14:06'),
('82edaaa3e8d63b2f7442f3f2199e3803', '87625e615967355b18866bfd41894377', 'delivered', '2018-04-12 10:46:13'),
('73d6995833620101fc0275c451f6f9e2', '79bb38211c0224e3862991d3557a5828', 'delivered', '2018-04-18 08:20:29'),
('0d8b3fb610ae4ac24891052ed60e8a2a', 'd2815a06e5b96751f1ebc04d6ae75fca', 'delivered', '2018-05-02 17:28:55'),
('91375775b1203d41f95ade228721b3a5', '4bfd77e89f8aa644e6d2b7de26ebcde6', 'delivered', '2018-05-06 13:06:51'),
('18d436f1bd867f1869bc3a16103a4b75', 'eb0f82d3736ca2bd8ec20d1be9163a66', 'delivered', '2018-05-09 08:43:26'),
('6a5560b5b974183928205724063cdfa6', '28b5e91436f06a375a7b4723af02d2fe', 'delivered', '2018-05-16 15:44:52'),
('97be7604e2c6e1cbccaa1103dbac25ca', '56521fe800b09bd2b9803bd47858e11b', 'delivered', '2018-06-16 16:01:11'),
('aaf164d36ed493530b104e9e76e44af9', '9038e96519dbd57f22235e0b79e1099f', 'delivered', '2018-06-24 11:33:49'),
('721ee49ca54fe5b73b1871b5e4cb1f57', 'b01a719a8ded8e727b7f6ab38e0df273', 'delivered', '2018-06-26 21:42:26'),
('7954d26fa0d387724ccb30d846ebbd9f', '31d8da0f80697e347d7fcf21eac83d3d', 'delivered', '2018-06-29 12:28:48'),
('15dd36b746e48dfec9824dcebef22b7f', '4bcc54d7aaf19f0ab804101e8aab291d', 'delivered', '2018-07-04 09:53:34'),
('e0f57f06590a2aee981778faa5b7c80c', '4f88e94ab992ddf656d58ed3c10360b9', 'delivered', '2018-07-09 12:06:05'),
('798a8105c87bcc1f35bc710d5b31278f', 'e8299043927a80150a49daed412b9ac9', 'delivered', '2018-07-17 14:31:04'),
('d8d281c1a1398a1e835fdc4adfb81e2a', '14c1e4101ca2dc7dbf876d9c9e6b11a6', 'delivered', '2018-07-23 20:50:50'),
('6c18e8919d8c368f2074946445b35dce', '97e451a140faf5f6c398d22d62f291ee', 'delivered', '2018-07-26 00:06:12'),
('8458b41c26bf20ba9b4ad514cacd4b2a', 'ce92916d7311f8b3b9e001361d02068a', 'delivered', '2018-08-02 12:05:55'),
('de11314f84cd5578a36ab8312ab5b5df', '9e5336e351aa9e91f0be9f38f189d097', 'invoiced', '2018-08-03 22:15:39'),
('dab96f487f4979e8da25ec94ecc1f33a', '7c19c4f65e4cc127df40bee5c38cc0fa', 'delivered', '2018-08-16 11:23:26'),
('edf5259d2b67344bab205bdd705eb9f8', 'd0de9a1f4f99b1ef24d62e647e0e2320', 'delivered', '2018-08-19 17:22:42'),
('e5c543adb388da035a48a7b7fd057f5a', '571f6f28fb074b6b25fe0b1f0cec0f74', 'delivered', '2018-08-19 18:33:26');

CREATE TABLE order_items (
  order_id VARCHAR(32),
  order_item_id INT,
  product_id VARCHAR(32),
  price DECIMAL(12,2),
  freight_value DECIMAL(12,2),
  PRIMARY KEY (order_id, order_item_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO order_items (order_id, order_item_id, product_id, price, freight_value) VALUES
('06b29dbcb820a53c15525933a91ada27', 1, 'c7e02747ef9366a4fb7f4ac4fd261c36', 96.99, 13.7),
('0d8b3fb610ae4ac24891052ed60e8a2a', 1, '422879e10f46682990de24d770e7f83d', 53.9, 0.0),
('0d8b3fb610ae4ac24891052ed60e8a2a', 2, '422879e10f46682990de24d770e7f83d', 53.9, 0.0),
('15dd36b746e48dfec9824dcebef22b7f', 1, '8086f94038559ec291bdf9f16172e86b', 26.19, 18.28),
('17e6035d2c8a3c133174ada65347a2e4', 1, '6e8d2a5a16437217f5ad2706ce6550b3', 59.9, 16.99),
('180956bcbdf2ff42e547ec8dec11ed1f', 1, '2174a02a3c42e648e408c9b3505c54d3', 174.51, 34.44),
('180956bcbdf2ff42e547ec8dec11ed1f', 2, '88c20c5a22f2ca169af8cfc2df00a7a2', 69.9, 68.88),
('180956bcbdf2ff42e547ec8dec11ed1f', 3, '88c20c5a22f2ca169af8cfc2df00a7a2', 69.9, 68.88),
('180956bcbdf2ff42e547ec8dec11ed1f', 4, '3625fbaf8284047185fb0351f2f84ae3', 169.9, 34.44),
('18d436f1bd867f1869bc3a16103a4b75', 1, '152fb81ee80836f3a26b06fa79a6749d', 199.99, 17.37),
('18eb75d1fa1fc1168de2bb0c4aa6dfd6', 1, '208e1df130afb08c59c387b356bc149a', 119.99, 50.0),
('2dad641c35a02f34b17ed17a7e2c1d0b', 1, 'f264c1d9b20b5e4a340254d0405e613b', 69.99, 17.74),
('2edc2a8fcbfceea30b10f1a27c5e4b10', 1, 'dc5fd9c9989813f354c865854be80178', 28.49, 10.96),
('300acffc653419f09eea9de45afa0460', 1, 'c47d256557f7fa30144ecea5722eebc2', 89.0, 24.55),
('338fbd3c36de682efeb03bf89d62ae95', 1, 'af0a917aec9cea3b353ece61a8825326', 89.9, 12.33),
('378895a1dc15cc571051e1b1c2e0c27d', 1, 'c48c077b8b116d8da988077363070d9b', 299.0, 44.12),
('47f545499e9ca5a70d3ec65e4e70adfd', 1, '8562e2c780a345b609e1b802d7e3e4ae', 79.9, 13.92),
('52ed4ea43ae701531f7a3a18b16783f8', 1, 'f71e07cf6e6d621aef3ff698bc4f2819', 19.9, 7.78),
('5412783dbeb40c1f689f31da23f7c38b', 1, 'a9f480bfc49f0b85e8394e1cdf685b4e', 54.9, 16.14),
('5b87678fe5651f0c1e5ee9bb16108947', 1, '5dd8e8df9f408e7b2feb9bfd44c6f011', 98.9, 14.42),
('5cfaa2e60887ab4aed7d4e637efe2156', 1, '2ec8497962cc5f7730756635a5cbbf16', 32.9, 17.6),
('6054edadd122478439d42520ff966ebb', 1, '5acad00c7ade065caf69af710c0bdd0c', 172.2, 8.95),
('613d338b0c2fb3b1dd0a73d6f3bfbdcc', 1, '5688e01178de72fdee95d7d456d387fd', 51.9, 16.8),
('661db6fa562954c6c672ee765c51a014', 1, 'f731f8587d4088c174397e010cf892a9', 56.99, 14.15),
('6a5560b5b974183928205724063cdfa6', 1, '8cc939634b5bc1029a1aa5fe945b8666', 129.9, 9.26),
('6c18e8919d8c368f2074946445b35dce', 1, '94475071013412139f862c0bd7e3bb37', 42.0, 8.45),
('721ee49ca54fe5b73b1871b5e4cb1f57', 1, 'd017a2151d543a9885604dc62a3d9dcc', 49.0, 15.44),
('73d6995833620101fc0275c451f6f9e2', 1, '23318fc7dadffdde2b4ebf8dadefcf68', 120.0, 29.1),
('76a144984e527482dad02200366231c1', 1, '9824c8a777b0a6ec687de43501ba3aba', 239.9, 16.43),
('7954d26fa0d387724ccb30d846ebbd9f', 1, '3c59055b72a9160589590ca99611487e', 14.8, 17.06),
('7954d26fa0d387724ccb30d846ebbd9f', 2, '3c59055b72a9160589590ca99611487e', 14.8, 17.06),
('798a8105c87bcc1f35bc710d5b31278f', 1, '5ad98f070157eeb5bb577282dd1a7f06', 141.0, 27.29),
('7b3dfd5f6a78e3b430e083bf1a909da0', 1, '11e70144cff3fcf2bb31adf12b91178c', 77.75, 16.3),
('7ced17eac048bb56b535174eae0bcb7d', 1, '7340a3839a1de1e99d149b8cf052a2ec', 69.9, 16.25),
('82edaaa3e8d63b2f7442f3f2199e3803', 1, '4298b7e67dc399c200662b569563a2b2', 139.8, 23.91),
('8458b41c26bf20ba9b4ad514cacd4b2a', 1, '7763c967c82c3f53fd256b1c786cd363', 171.9, 28.48),
('91375775b1203d41f95ade228721b3a5', 1, 'd34ec3c23c142291062f958688a1b41c', 54.54, 22.96),
('97be7604e2c6e1cbccaa1103dbac25ca', 1, '261dc97192b478e60fd1318cd0650618', 39.0, 14.58),
('9e89b029e7fb38004f9e2d3b4055610e', 1, 'fc0234a0ca2e8c140d56247254f8e618', 119.9, 29.24),
('a48666b91822bf899e34f73323d5dc37', 1, '0705b33fb285827a578fce4899f1b921', 22.5, 16.78),
('a4887ea2ccd5e37945934525a9939e9c', 1, '6b00cb3fe05c73d0acef3fd949a34c0f', 45.99, 7.39),
('aaf164d36ed493530b104e9e76e44af9', 1, 'f20135d2d37130bbd6a2a9fa2e501e8f', 55.0, 8.55),
('ac93f3268c252129f7561fdaea567c6b', 1, 'f422d0d9f8b5f7c27289382b14b61248', 66.99, 17.21),
('b124d85cd6e55467812fa1bab3dce946', 1, '2028bf1b01cafb2d2b1901fca4083222', 56.99, 7.78),
('b1498d9178bbadef1684ec3c4413cd31', 1, '0c79aab7a6a2449f932887fb3c8d0127', 58.5, 11.02),
('bb1af69d9c3122c683d442d8af845410', 1, '5a848e4ab52fd5445cdc07aab1c40e48', 122.99, 8.63),
('c5b859a429fc1d63c1444ad6a7a52d27', 1, 'bb50f2e236e5eea0100680137654686c', 325.0, 18.71),
('d8d281c1a1398a1e835fdc4adfb81e2a', 1, '9e0873e9ac04b12f282b81af5daebd2e', 664.0, 38.41),
('dab96f487f4979e8da25ec94ecc1f33a', 1, 'a755921e6627c919c9693f6b34884767', 61.9, 23.23),
('de11314f84cd5578a36ab8312ab5b5df', 1, 'e7cc48a9daff5436f63d3aad9426f28b', 170.0, 10.32),
('de9330ec1dd0af0751b5c24b612917d0', 1, '67bea89008edcb996cfe4e3d062b62a8', 46.99, 17.6),
('e0f57f06590a2aee981778faa5b7c80c', 1, '2776dfdf555739816e6987a1f00e9224', 149.9, 63.07),
('e0f57f06590a2aee981778faa5b7c80c', 2, '2776dfdf555739816e6987a1f00e9224', 149.9, 63.07),
('e5c543adb388da035a48a7b7fd057f5a', 1, 'e06ff9a961edac4a89f5451882861adf', 114.99, 15.11),
('edf5259d2b67344bab205bdd705eb9f8', 1, '94eecc7cef7bc0bb31e2c26526efdd0a', 68.88, 44.28),
('fe9ff842f65047f5a82c48905a18cc98', 1, '7efc9c66bf68e3026c7846b0ec3e8682', 9.5, 8.72);

CREATE TABLE payments (
  order_id VARCHAR(32),
  payment_sequential INT,
  payment_type VARCHAR(30),
  payment_installments INT,
  payment_value DECIMAL(12,2),
  PRIMARY KEY (order_id, payment_sequential),
  FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments (order_id, payment_sequential, payment_type, payment_installments, payment_value) VALUES
('5cfaa2e60887ab4aed7d4e637efe2156', 1, 'credit_card', 5, 50.5),
('edf5259d2b67344bab205bdd705eb9f8', 1, 'credit_card', 4, 113.16),
('de11314f84cd5578a36ab8312ab5b5df', 1, 'credit_card', 1, 180.32),
('b124d85cd6e55467812fa1bab3dce946', 1, 'credit_card', 1, 64.77),
('2dad641c35a02f34b17ed17a7e2c1d0b', 1, 'boleto', 1, 87.73),
('8458b41c26bf20ba9b4ad514cacd4b2a', 1, 'voucher', 1, 200.38),
('180956bcbdf2ff42e547ec8dec11ed1f', 1, 'credit_card', 10, 690.86),
('300acffc653419f09eea9de45afa0460', 1, 'credit_card', 5, 113.55),
('fe9ff842f65047f5a82c48905a18cc98', 1, 'credit_card', 1, 18.22),
('15dd36b746e48dfec9824dcebef22b7f', 1, 'credit_card', 2, 44.47),
('47f545499e9ca5a70d3ec65e4e70adfd', 1, 'boleto', 1, 93.82),
('7954d26fa0d387724ccb30d846ebbd9f', 1, 'voucher', 1, 63.72),
('6c18e8919d8c368f2074946445b35dce', 1, 'credit_card', 1, 50.45),
('e5c543adb388da035a48a7b7fd057f5a', 1, 'credit_card', 2, 130.1),
('18d436f1bd867f1869bc3a16103a4b75', 2, 'credit_card', 2, 150.0),
('52ed4ea43ae701531f7a3a18b16783f8', 1, 'credit_card', 2, 27.68),
('b1498d9178bbadef1684ec3c4413cd31', 1, 'credit_card', 6, 69.52),
('9e89b029e7fb38004f9e2d3b4055610e', 1, 'credit_card', 3, 149.14),
('91375775b1203d41f95ade228721b3a5', 1, 'credit_card', 5, 77.5),
('82edaaa3e8d63b2f7442f3f2199e3803', 1, 'credit_card', 2, 163.71),
('e0f57f06590a2aee981778faa5b7c80c', 1, 'boleto', 1, 425.94),
('721ee49ca54fe5b73b1871b5e4cb1f57', 1, 'credit_card', 1, 64.44),
('2edc2a8fcbfceea30b10f1a27c5e4b10', 1, 'credit_card', 1, 39.45),
('76a144984e527482dad02200366231c1', 1, 'credit_card', 1, 256.33),
('7ced17eac048bb56b535174eae0bcb7d', 1, 'credit_card', 5, 86.15),
('ac93f3268c252129f7561fdaea567c6b', 1, 'boleto', 1, 84.2),
('5b87678fe5651f0c1e5ee9bb16108947', 1, 'boleto', 1, 113.32),
('73d6995833620101fc0275c451f6f9e2', 1, 'boleto', 1, 149.1),
('aaf164d36ed493530b104e9e76e44af9', 1, 'credit_card', 1, 63.55),
('6054edadd122478439d42520ff966ebb', 1, 'credit_card', 10, 181.15),
('5412783dbeb40c1f689f31da23f7c38b', 1, 'credit_card', 5, 71.04),
('613d338b0c2fb3b1dd0a73d6f3bfbdcc', 1, 'credit_card', 1, 68.7),
('a48666b91822bf899e34f73323d5dc37', 1, 'credit_card', 1, 4.28),
('dab96f487f4979e8da25ec94ecc1f33a', 1, 'credit_card', 4, 85.13),
('de9330ec1dd0af0751b5c24b612917d0', 1, 'boleto', 1, 64.59),
('18eb75d1fa1fc1168de2bb0c4aa6dfd6', 1, 'credit_card', 5, 169.99),
('a48666b91822bf899e34f73323d5dc37', 2, 'voucher', 1, 35.0),
('798a8105c87bcc1f35bc710d5b31278f', 1, 'credit_card', 4, 168.29),
('17e6035d2c8a3c133174ada65347a2e4', 1, 'credit_card', 7, 76.89),
('97be7604e2c6e1cbccaa1103dbac25ca', 1, 'boleto', 1, 53.58),
('c5b859a429fc1d63c1444ad6a7a52d27', 1, 'credit_card', 7, 343.71),
('bb1af69d9c3122c683d442d8af845410', 1, 'credit_card', 1, 131.62),
('0d8b3fb610ae4ac24891052ed60e8a2a', 1, 'boleto', 1, 107.8),
('06b29dbcb820a53c15525933a91ada27', 1, 'credit_card', 1, 110.69),
('378895a1dc15cc571051e1b1c2e0c27d', 1, 'credit_card', 7, 343.12),
('7b3dfd5f6a78e3b430e083bf1a909da0', 1, 'credit_card', 4, 94.05),
('a4887ea2ccd5e37945934525a9939e9c', 1, 'credit_card', 1, 53.38),
('d8d281c1a1398a1e835fdc4adfb81e2a', 1, 'credit_card', 7, 702.41),
('661db6fa562954c6c672ee765c51a014', 1, 'credit_card', 3, 71.14),
('18d436f1bd867f1869bc3a16103a4b75', 1, 'credit_card', 1, 67.36),
('6a5560b5b974183928205724063cdfa6', 1, 'credit_card', 1, 139.16),
('338fbd3c36de682efeb03bf89d62ae95', 1, 'debit_card', 1, 102.23);

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation;


-- Query 1: Display the first 10 customers
SELECT * FROM customers
LIMIT 10;

-- Display delivered orders

SELECT * FROM orders
WHERE order_status = 'delivered';

SELECT * FROM order_items
ORDER BY price DESC
LIMIT 10;

SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- Query 1: Display the first 10 customers

SELECT * FROM customers
LIMIT 10;

-- Display delivered orders

SELECT * FROM orders
WHERE order_status = 'delivered';

-- Display the top 10 highest-priced order items

SELECT * FROM order_items
ORDER BY price DESC
LIMIT 10;

-- Count orders by order status

SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- Query 5: Calculate total product sales revenue

SELECT ROUND(SUM(price), 2) AS total_revenue
FROM order_items;

-- Query 6: Calculate average selling price

SELECT ROUND(AVG(price), 2) AS average_price
FROM order_items;

-- Query 7: Find minimum and maximum selling prices

SELECT MIN(price) AS minimum_price,
       MAX(price) AS maximum_price
FROM order_items;

-- Query 8: Calculate total customers

SELECT COUNT(DISTINCT customer_unique_id) AS total_customers
FROM customers;

-- Query 9: INNER JOIN

SELECT c.customer_city,
       c.customer_state,
       o.order_id,
       o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 10;

-- Query 10: LEFT JOIN

SELECT c.customer_id,
       c.customer_city,
       o.order_id,
       o.order_status
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
LIMIT 10;

-- Query 11: RIGHT JOIN

SELECT o.order_id,
       o.order_status,
       p.payment_type,
       p.payment_value
FROM payments p
RIGHT JOIN orders o
ON p.order_id = o.order_id
LIMIT 10;

-- Query 12: Products priced above average

SELECT product_id, price
FROM order_items
WHERE price > (
    SELECT AVG(price)
    FROM order_items
)
ORDER BY price DESC;

-- Query 13: Customers with delivered orders

SELECT customer_id, customer_city, customer_state
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    WHERE order_status = 'delivered'
);

-- Query 14: Highest payment value

SELECT order_id, payment_type, payment_value
FROM payments
WHERE payment_value = (
    SELECT MAX(payment_value)
    FROM payments
);

-- Query 15: Customer order view

CREATE OR REPLACE VIEW customer_order_view AS
SELECT c.customer_id,
       c.customer_city,
       c.customer_state,
       o.order_id,
       o.order_status
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

SELECT * FROM customer_order_view
LIMIT 10;

-- Query 16: Product sales view

CREATE OR REPLACE VIEW product_sales_view AS
SELECT product_id,
       COUNT(*) AS units_sold,
       ROUND(SUM(price), 2) AS total_sales
FROM order_items
GROUP BY product_id;

SELECT * FROM product_sales_view
ORDER BY total_sales DESC
LIMIT 10;

-- Query 17: Payment analysis view

CREATE OR REPLACE VIEW payment_analysis_view AS
SELECT payment_type,
       COUNT(*) AS total_payments,
       ROUND(SUM(payment_value), 2) AS total_amount,
       ROUND(AVG(payment_value), 2) AS average_payment
FROM payments
GROUP BY payment_type;

SELECT * FROM payment_analysis_view;

-- Query 18: Create index on order status

CREATE INDEX idx_order_status
ON orders(order_status);

SHOW INDEX FROM orders;

-- Query 19: Create index on product price

CREATE INDEX idx_product_price
ON order_items(price);

SHOW INDEX FROM order_items;

-- Query 20: Analyze query execution plan

EXPLAIN
SELECT * FROM order_items
WHERE price > 100;