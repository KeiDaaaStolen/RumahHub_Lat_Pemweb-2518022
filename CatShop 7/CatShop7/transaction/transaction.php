<!DOCTYPE html>
<html lang="en">

<head>
   <meta charset="UTF-8" />
   <link rel="icon" href="../assets/icon.png" />
   <link rel="stylesheet" href="../css/admin.css" />
   <!-- Boxicons CDN Link -->
   <link href="https://unpkg.com/boxicons@2.0.7/css/boxicons.min.css" rel="stylesheet" />
   <meta name="viewport" content="width=device-width, initial-scale=1.0" />
   <title>Catshop Admin | Transaction</title>
</head>

<body>
   <div class="sidebar">
      <div class="logo-details">
         <i class="bx bx-category"></i>
         <span class="logo_name">CatShop</span>
      </div>
      <ul class="nav-links">
         <li>
            <a href="../admin.php" class="active">
               <i class="bx bx-grid-alt"></i>
               <span class="links_name">Dashboard</span>
            </a>
         </li>
         <li>
            <a href="../categories/categories.php">
               <i class="bx bx-box"></i>
               <span class="links_name">Categories</span>
            </a>
         </li>
         <li>
            <a href="../transaction/transaction.php">
               <i class="bx bx-list-ul"></i>
               <span class="links_name">Transaction</span>
            </a>
         </li>
         <li>
   			<a href="logout.php">
					<i class="bx bx-log-out"></i>
					<span class="links_name">Log out</span>
   			</a>
			</li>
      </ul>
   </div>
   <section class="home-section">
      <nav>
         <div class="sidebar-button">
            <i class="bx bx-menu sidebarBtn"></i>
         </div>
         <div class="profile-details">
            <span class="admin_name">Catshop Admin</span>
         </div>
      </nav>
      <div class="home-content">
         <h3>Transaction</h3>
         <table class="table-data">
            <thead>
               <tr>
                  <th>Tanggal</th>
                  <th>Nama</th>
                  <th>Kategori</th>
                  <th>Harga</th>
                  <th>Status</th>
                  <th>Action</th>
               </tr>
            </thead>
            <tbody>
               <tr>
                  <td>10-11-2026</td>
                  <td>Dhandi</td>
                  <td>Kucing Persia</td>
                  <td>2500000</td>
                  <td>
                     <p class="success">Success</p>
                  </td>
                  <td>
                     <button class="btn_detail"
                        onclick="showDetails('10-11-2026', 'Dhandi', 'Kucing Persia', '2500000', 'Success')">Detail</button>
                  </td>
               </tr>
               <tr>
                  <td>11-11-2026</td>
                  <td>Dinda</td>
                  <td>Kucing Anggora</td>
                  <td>2000000</td>
                  <td>
                     <p class="success">Success</p>
                  </td>
                  <td>
                     <button class="btn_detail"
                        onclick="showDetails('11-11-2026', 'Dinda', 'Anggora', '2000000', 'Success')">Detail</button>
                  </td>
                  <tr>
                  <td>12-11-2026</td>
                  <td>Maya</td>
                  <td>Kucing Maine Coon</td>
                  <td>5000000</td>
                  <td>
                     <p class="pending">Pending</p>
                  </td>
                  <td>
                     <button class="btn_detail"
                        onclick="showDetails('12-11-2026', 'Maya', 'Kucing Maine Coon', '5000000', 'Pending')">Detail</button>
                  </td>
                  <tr>
                  <td>13-11-2026</td>
                  <td>Budi Santoso</td>
                  <td>Kucing Kampung</td>
                  <td>300000</td>
                  <td>
                     <p class="success">Success</p>
                  </td>
                  <td>
                     <button class="btn_detail"
                        onclick="showDetails('13-11-2026', 'Budi Santoso', 'Kucing Kampung', '300000', 'Success')">Detail</button>
                  </td>
                  <tr>
                  <td>14-11-2026</td>
                  <td>Siti Aminah</td>
                  <td>Kucing British Shorthair</td>
                  <td>3500000</td>
                  <td>
                     <p class="pending">Pending</p>
                  </td>
                  <td>
                     <button class="btn_detail"
                        onclick="showDetails('14-11-2026', 'Siti Aminah', 'Kucing British Shorthair', '3500000', 'Pending')">Detail</button>
                  </td>
               </tr>
               <!-- Add more rows as needed -->
            </tbody>
         </table>
      </div>
   </section>
   <script>
      let sidebar = document.querySelector(".sidebar");
      let sidebarBtn = document.querySelector(".sidebarBtn");
      sidebarBtn.onclick = function () {
         sidebar.classList.toggle("active");
         if (sidebar.classList.contains("active")) {
            sidebarBtn.classList.replace("bx-menu", "bx-menu-alt-right");
         } else sidebarBtn.classList.replace("bx-menu-alt-right", "bx-menu");
      };
      function showDetails(tanggal, nama, kategori, harga, status) {
         alert(`Tanggal: ${tanggal}\nNama: ${nama}\nKategori: ${kategori}\nHarga: ${harga}\nStatus: ${status}`);
      }
   </script>
</body>

</html>
