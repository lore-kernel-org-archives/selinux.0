Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678874;
	b=dfKH4Pz88Okvbydnd0jdQEQpQDqv0hSLjeDgHq4cIROY/frOssssHVx72XuVSzUPbx8/
	 jiN+9CHb+/ldLLSZEBRaAlZzViwmmKVxfkvF/4gfJr7GzZvpi0sStqVIF4o9Cgf0QlKW7
	 hS7sne33qPx0y6n7eo2m51fA6owR1zlZD1pnvWaJQ3u/lSIYw2L11blqTJ5M9be0affbb
	 BgIv31TsJfuVFN+ArAFB2IEk0lele+WcFvB7EjSDkVrKkNIE4aJrokC3RTp7icPYcOqM6
	 +YdSPA98Kzymw07+RovVeYV0t5+8uDEJo4EedXyQ6CKvcixFMRRhlFlp1rFCT7CH5fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sDnNl4v7MuzRsbnhk58i9MN0kK4JXdVK+Ncl6djbJ0g=;
	b=cZp9Hr7foDAxVFcUAiiGSzPkQfpIGpZJ4+g21vSZbtwd5Qstf9fAJp0HJFW/Gp1dPQN8
	 AH7Dwr4t03TP1zM10+PhilTY1k9U4z5ed4GI/2zAmkXv0s5gIyw0TlWeXEdhOTocZef2+
	 sHwJlDAG/BTwqRBJXJaTQTj+osUH+ms3n1nwWPhSmhc8nASUz/Sp6JX0nU2CtY9L222LM
	 dosKakogRpHnwqvamiFjq492B4gRmo/ByMD6An0e+ro7hcy26vP4JLyE9cluCWy8LeIuL
	 VInyidLCwPsa/S8LGARebTElNsiMbE1OpdZluqVNAVw2VfH1XNoqmjauInzN4yo8twQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYEI0Wtj;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F87A606A31C
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 21:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F87A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zYEI0Wtj
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-537548b811aso30269141cf.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 13:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796678872; x=1797283672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sDnNl4v7MuzRsbnhk58i9MN0kK4JXdVK+Ncl6djbJ0g=;
        b=zYEI0WtjPUDkM2p83rrf231GDr6F7gQpLdHLPNq32CIdkJ/sTgcsyVYbCHOdRzLK78
         whK4MgO/zSPDKi/n/GAi1J2IVavcxgUp1G5lvSktbxgMhtZNuihPVbxRmUIOdPCkldy/
         aXYBlPME5+xheIy3ZHsQDegRgvaam2/tNEaJpFo76/tqp58hs16GXm3oKwm/NnrtmCFB
         u/vorZrHvQ0pTFxpvLLcwb2gvVONm3cbu/r4kLWfgrHj5qw0NkrGDisgeTCwy6wLTbSR
         pOz2Hf/MWEDR4bf4jbGa4/duBkyDcNSHdDPcw3oxSX3uEX7jzE2P5Asilag18gy80KkS
         xjdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796678872; x=1797283672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDnNl4v7MuzRsbnhk58i9MN0kK4JXdVK+Ncl6djbJ0g=;
        b=aD3y8aWFepys2WeY/elGmT3igTyYZfSYw4n8qnDm9bNx31W+4ppaUueNqQxnwvdxf1
         P9MtnLX3Ps9vIee6w7l/CLS0zAWhWHwUAK+NherIDw+812udk4GUvFj+GZBvVlPz7/qd
         wXdbMkKGruARkRc0aIHrf+cyrKGQOdnsEZ26z+58BBoslcu0g6Fqeuk2KzE8c25T96jk
         f9+bhqDb01UwG9z+O93/cgqIog+duvw4ApKM9pExV1qLK836vnN08G4qYepAf8DXjcVe
         Mtb6Nr5xnzCJksakPdioUOevAyh0wKzmuutgpkTeKidXAXH7/BgriRewbpZNscTCjAde
         13KA==
X-Gm-Message-State: APuU4Z/7Ta2waqnHls5poqrvljyakCc4HF7/R+fcljWEeXvYYQg1QOby
	14lR7qgjfCi6JnX3cQF9aSC0VVAWMYEnAu4xyBTKtG01H7NzNPGnZjhovvAc7wlw
X-Gm-Gg: AZFdTZdEuHO/W0v1+Fgplf/89MPSRDbJEAt5pnFkFjh5FP8TeywpBo3M9YnPUqGlXoJ
	z/5mWz5tNT1dtlnqF2nTlJTW/z7OFjJB7EdLlExq9R5WDoFlz8lbElHO9h5/+QJfNMEkT81SPNS
	Ll4QMFu/iaZlf2PQFrHbeckskjYJfn6M5tP3i1RLU2I+Dklv8LuFGlozuEMM6KLSfOHYpRe/yhA
	eRzMM3paMVFm6ST5NAbYa32U8vafi2l+scoyPfJq6gsrsE+AQG3DvR3p9BtD147laKZ6LtqXT1r
	UDwNOp/vSnclwnfkhKaXzLs00qHSyX04tz6u2JJqNg2zz4boBLDNMqN8Uo53Ot9eEYuYzKHaldL
	wdPhVa2jk6hFuFkhV46iOwqIcLd+KmL9NmOdUA9eoeYIGaaLs1NTFMoo+BxGh7LWk5cRf0RGpqN
	JDB50qUSEXApJEhOmZZvguN4HfIGs+vu3m7qkL1ktztiB1XChpPt/DqTG6U5mSB2QHry/koRYlW
	CUxg1OqF9js/PaxFdnWhB77mF/Zq1F5kgkaIQ1uEV198osdJSbErGJKE08aNN1/yWY7vmGMY2hn
	g9m5oVWH1uGUsQ4r1c+X9KuBEuFmDGXqbdSdweGQydYhOn8Fu7sm8/ZMXrqXyAyn5/QMA76MAoo
	h5c+kY9/0v3oFAnCi3n1+h13yqdgw353NreQPNgNZJqQgJKBRutHqG4ORGrQDmutorh+USuxeP6
	FfngO0KwYTinHAEnuM6cuIQKZ9ggWIuGo8vrqomrFcno0FMg==
X-Received: by 2002:a05:622a:5588:b0:533:42e0:a1ee with SMTP id d75a77b69052e-55e38c63e1cmr185232441cf.37.1796678872250;
        Mon, 07 Dec 2026 13:27:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3669184csm101197621cf.27.2026.12.07.13.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:27:51 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3] tests/mmap: test MAP_SHARED_VALIDATE flag
Date: Mon,  7 Dec 2026 16:27:35 -0500
Message-ID: <20261207212736.126489-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

For each MAP_SHARED test that supports MAP_SHARED_VALIDATE, test
MAP_SHARED_VALIDATE too. This will fail on kernels that lack commit
beb0ae6bcd75 ("selinux: check MAP_SHARED_VALIDATE mappings as
shared").

Link: https://github.com/SELinuxProject/selinux-kernel/issues/78
Link: https://lore.kernel.org/selinux/20261106182913.15233-1-stephen.smalley.work@gmail.com/
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 tests/mmap/mmap_file_shared.c             | 12 +++--
 tests/mmap/mmap_hugetlb_anon_shared.c     | 25 +++++++++-
 tests/mmap/mprotect_file_shared.c         | 32 +++++++++----
 tests/mmap/mprotect_hugetlb_anon_shared.c | 26 +++++++++--
 tests/mmap/test                           | 56 +++++++++++++++++++++--
 5 files changed, 129 insertions(+), 22 deletions(-)

diff --git a/tests/mmap/mmap_file_shared.c b/tests/mmap/mmap_file_shared.c
index ad349a4..2d719d4 100644
--- a/tests/mmap/mmap_file_shared.c
+++ b/tests/mmap/mmap_file_shared.c
@@ -8,16 +8,17 @@
 
 void usage(const char *progname)
 {
-	fprintf(stderr, "usage: %s [-r] file\n", progname);
+	fprintf(stderr, "usage: %s [-rs] file\n", progname);
 	exit(1);
 }
 
 int main(int argc, char **argv)
 {
 	char *ptr;
-	int fd, opt, prot = PROT_READ | PROT_WRITE | PROT_EXEC;
+	int fd, opt, shared = MAP_SHARED, prot = PROT_READ | PROT_WRITE | PROT_EXEC;
+	const size_t length = 4096;
 
-	while ((opt = getopt(argc, argv, "r")) != -1) {
+	while ((opt = getopt(argc, argv, "rs")) != -1) {
 		switch (opt) {
 		case 'r':
 			if (personality(READ_IMPLIES_EXEC) == -1) {
@@ -26,6 +27,9 @@ int main(int argc, char **argv)
 			}
 			prot &= ~PROT_EXEC;
 			break;
+		case 's':
+			shared = MAP_SHARED_VALIDATE;
+			break;
 		default:
 			usage(argv[0]);
 			break;
@@ -41,7 +45,7 @@ int main(int argc, char **argv)
 		exit(1);
 	}
 
-	ptr = mmap(NULL, 4096, prot, MAP_SHARED, fd, 0);
+	ptr = mmap(NULL, length, prot, shared, fd, 0);
 	if (ptr == MAP_FAILED) {
 		perror("mmap");
 		close(fd);
diff --git a/tests/mmap/mmap_hugetlb_anon_shared.c b/tests/mmap/mmap_hugetlb_anon_shared.c
index c1a8722..4abc917 100644
--- a/tests/mmap/mmap_hugetlb_anon_shared.c
+++ b/tests/mmap/mmap_hugetlb_anon_shared.c
@@ -9,13 +9,34 @@
 # define MAP_HUGETLB 0x40000
 #endif
 
-int main(void)
+void usage(const char *progname)
+{
+	fprintf(stderr, "usage: %s [-s]\n", progname);
+	exit(1);
+}
+
+int main(int argc, char **argv)
 {
 	char *ptr;
+	int opt, shared = MAP_SHARED;
 	long length = getdefaulthugesize();
 
+	while ((opt = getopt(argc, argv, "s")) != -1) {
+		switch (opt) {
+		case 's':
+			shared = MAP_SHARED_VALIDATE;
+			break;
+		default:
+			usage(argv[0]);
+			break;
+		}
+	}
+
+	if ((argc - optind) != 0)
+		usage(argv[0]);
+
 	ptr = mmap(NULL, length, PROT_READ | PROT_WRITE | PROT_EXEC,
-		   MAP_SHARED | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
+		   shared | MAP_ANONYMOUS | MAP_HUGETLB, -1, 0);
 	if (ptr == MAP_FAILED) {
 		perror("mmap");
 		exit(1);
diff --git a/tests/mmap/mprotect_file_shared.c b/tests/mmap/mprotect_file_shared.c
index d1e5465..0761de1 100644
--- a/tests/mmap/mprotect_file_shared.c
+++ b/tests/mmap/mprotect_file_shared.c
@@ -5,31 +5,47 @@
 #include <fcntl.h>
 #include <sys/mman.h>
 
+void usage(const char *progname)
+{
+	fprintf(stderr, "usage: %s [-s] file\n", progname);
+	exit(1);
+}
+
 int main(int argc, char **argv)
 {
 	char *ptr;
-	int rc;
+	int rc, opt, shared = MAP_SHARED;
 	int fd;
+	const size_t length = 4096;
 
-	if (argc != 2) {
-		fprintf(stderr, "usage: %s file\n", argv[0]);
-		exit(1);
+	while ((opt = getopt(argc, argv, "s")) != -1) {
+		switch (opt) {
+		case 's':
+			shared = MAP_SHARED_VALIDATE;
+			break;
+		default:
+			usage(argv[0]);
+			break;
+		}
 	}
 
-	fd = open(argv[1], O_RDWR);
+	if ((argc - optind) != 1)
+		usage(argv[0]);
+
+	fd = open(argv[optind], O_RDWR);
 	if (fd < 0) {
-		perror(argv[1]);
+		perror(argv[optind]);
 		exit(1);
 	}
 
-	ptr = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd,
+	ptr = mmap(NULL, length, PROT_READ | PROT_WRITE, shared, fd,
 		   0);
 	if (ptr == MAP_FAILED) {
 		perror("mmap");
 		exit(1);
 	}
 
-	rc = mprotect(ptr, 4096, PROT_READ | PROT_EXEC);
+	rc = mprotect(ptr, length, PROT_READ | PROT_EXEC);
 	if (rc < 0) {
 		perror("mprotect");
 		exit(1);
diff --git a/tests/mmap/mprotect_hugetlb_anon_shared.c b/tests/mmap/mprotect_hugetlb_anon_shared.c
index 52707ef..af78e0c 100644
--- a/tests/mmap/mprotect_hugetlb_anon_shared.c
+++ b/tests/mmap/mprotect_hugetlb_anon_shared.c
@@ -9,14 +9,34 @@
 # define MAP_HUGETLB 0x40000
 #endif
 
-int main(void)
+void usage(const char *progname)
+{
+	fprintf(stderr, "usage: %s [-s]\n", progname);
+	exit(1);
+}
+
+int main(int argc, char **argv)
 {
 	char *ptr;
-	int rc;
+	int rc, opt, shared = MAP_SHARED;
 	long length = getdefaulthugesize();
 
+	while ((opt = getopt(argc, argv, "s")) != -1) {
+		switch (opt) {
+		case 's':
+			shared = MAP_SHARED_VALIDATE;
+			break;
+		default:
+			usage(argv[0]);
+			break;
+		}
+	}
+
+	if ((argc - optind) != 0)
+		usage(argv[0]);
+
 	ptr = mmap(NULL, length, PROT_READ | PROT_WRITE,
-		   MAP_SHARED | MAP_ANONYMOUS | MAP_HUGETLB, -1,
+		   shared | MAP_ANONYMOUS | MAP_HUGETLB, -1,
 		   0);
 	if (ptr == MAP_FAILED) {
 		perror("mmap");
diff --git a/tests/mmap/test b/tests/mmap/test
index b7cd56a..7801ed0 100755
--- a/tests/mmap/test
+++ b/tests/mmap/test
@@ -3,7 +3,7 @@
 use Test;
 
 BEGIN {
-    $test_count            = 30;
+    $test_count            = 34;
     $test_hugepages        = 0;
     $test_exec_checking    = 0;
     $test_map_checking     = 0;
@@ -12,23 +12,23 @@ BEGIN {
     system("echo 1 > /proc/sys/vm/nr_hugepages 2> /dev/null");
     if ( system("grep -q 1 /proc/sys/vm/nr_hugepages 2> /dev/null") == 0 ) {
         $test_hugepages = 1;
-        $test_count += 8;
+        $test_count += 12;
     }
 
     if ( system("grep -q 0 /sys/fs/selinux/checkreqprot 2> /dev/null") == 0 ) {
         $test_exec_checking = 1;
-        $test_count += 4;
+        $test_count += 6;
     }
 
     if ( system("grep -q '/dev .*noexec' /proc/self/mounts 2> /dev/null") != 0 )
     {
         $test_devzero_checking = 1;
-        $test_count += 4;
+        $test_count += 8;
     }
 
     if ( -e '/sys/fs/selinux/class/file/perms/map' ) {
         $test_map_checking = 1;
-        $test_count += 1;
+        $test_count += 2;
     }
 
     plan tests => $test_count;
@@ -79,6 +79,13 @@ if ($test_devzero_checking) {
     $result = system
 "runcon -t test_no_mmap_dev_zero_t $basedir/mmap_file_shared /dev/zero 2>&1";
     ok($result);
+    $result =
+      system
+      "runcon -t test_mmap_dev_zero_t $basedir/mmap_file_shared -s /dev/zero";
+    ok( $result, 0 );
+    $result = system
+"runcon -t test_no_mmap_dev_zero_t $basedir/mmap_file_shared -s /dev/zero 2>&1";
+    ok($result);
 }
 
 # Test success and failure for mprotect w/ anonymous shared memory.
@@ -100,6 +107,12 @@ if ($test_devzero_checking) {
     $result = system
 "runcon -t test_no_mprotect_dev_zero_t $basedir/mprotect_file_shared /dev/zero 2>&1";
     ok($result);
+    $result = system
+"runcon -t test_mprotect_dev_zero_t $basedir/mprotect_file_shared -s /dev/zero";
+    ok( $result, 0 );
+    $result = system
+"runcon -t test_no_mprotect_dev_zero_t $basedir/mprotect_file_shared -s /dev/zero 2>&1";
+    ok($result);
 }
 
 # Test success and failure for execheap, independent of execmem.
@@ -139,6 +152,12 @@ ok( $result, 0 );
 $result = system
   "runcon -t test_file_rw_t $basedir/mmap_file_shared $basedir/temp_file 2>&1";
 ok($result);
+$result = system
+  "runcon -t test_file_rwx_t $basedir/mmap_file_shared -s $basedir/temp_file";
+ok( $result, 0 );
+$result = system
+"runcon -t test_file_rw_t $basedir/mmap_file_shared -s $basedir/temp_file 2>&1";
+ok($result);
 
 if ($test_exec_checking) {
 
@@ -149,12 +168,21 @@ if ($test_exec_checking) {
     $result = system
 "runcon -t test_file_rw_t -- $basedir/mmap_file_shared -r $basedir/temp_file 2>&1";
     ok($result);
+    $result = system
+"runcon -t test_file_rwx_t -- $basedir/mmap_file_shared -r -s $basedir/temp_file";
+    ok( $result, 0 );
+    $result = system
+"runcon -t test_file_rw_t -- $basedir/mmap_file_shared -r -s $basedir/temp_file 2>&1";
+    ok($result);
 }
 
 if ($test_map_checking) {
     $result = system
 "runcon -t test_no_map_t -- $basedir/mmap_file_shared $basedir/temp_file 2>&1";
     ok($result);
+    $result = system
+"runcon -t test_no_map_t -- $basedir/mmap_file_shared -s $basedir/temp_file 2>&1";
+    ok($result);
 }
 
 # Test success and failure for file execute on mprotect w/ file shared mapping.
@@ -164,6 +192,12 @@ ok( $result, 0 );
 $result = system
 "runcon -t test_file_rw_t $basedir/mprotect_file_shared $basedir/temp_file 2>&1";
 ok($result);
+$result = system
+"runcon -t test_file_rwx_t $basedir/mprotect_file_shared -s $basedir/temp_file";
+ok( $result, 0 );
+$result = system
+"runcon -t test_file_rw_t $basedir/mprotect_file_shared -s $basedir/temp_file 2>&1";
+ok($result);
 
 # Test success and failure for execmem on mmap w/ file private mapping.
 $result = system
@@ -206,6 +240,12 @@ if ($test_hugepages) {
     $result = system
       "runcon -t test_no_execmem_t $basedir/mmap_hugetlb_anon_shared 2>&1";
     ok($result);
+    $result =
+      system "runcon -t test_execmem_t $basedir/mmap_hugetlb_anon_shared -s";
+    ok( $result, 0 );
+    $result = system
+      "runcon -t test_no_execmem_t $basedir/mmap_hugetlb_anon_shared -s 2>&1";
+    ok($result);
 
 # Test success and failure for execmem on mprotect w/ hugetlb anonymous shared memory.
     $result = system
@@ -214,6 +254,12 @@ if ($test_hugepages) {
     $result = system
 "runcon -t test_no_mprotect_anon_shared_t $basedir/mprotect_hugetlb_anon_shared 2>&1";
     ok($result);
+    $result = system
+"runcon -t test_mprotect_anon_shared_t $basedir/mprotect_hugetlb_anon_shared -s";
+    ok( $result, 0 );
+    $result = system
+"runcon -t test_no_mprotect_anon_shared_t $basedir/mprotect_hugetlb_anon_shared -s 2>&1";
+    ok($result);
 
 # Test success and failure for execmem on mmap w/ hugetlb anonymous private memory.
     $result =
-- 
2.56.1

