Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672866;
	b=XgScBYEMSZ3T/43smWWBo7Ng+7TZI2Z9XC5LVyXvYlolu9Up3q2W8b+CmAu0LVTogxBH
	 wnWr07qkCSVDrbkw+2ZLTYySS+FyQAQSi21mk2opx25YKVFzUpgBB0kjpiG+1gn5Ikxkz
	 q2voYHaAD3mCNcTv4x/nSUF3tE4aO2WaFpzMzswrKOUDjFf8hOUssvmEQtFiCMOaokAt1
	 5m8HqaFhP66JzjTGdo+6nL7LB0mYJVgZFt0OFTX9xRddg359tbgIecZKwxoBcEelwIDJ9
	 it2r17rQ4KQglCKONrqDKYtM2A1x4UVrUIUifCbLeXuHnb5tuSIe8fm3XnhJcyNrkjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=4Q67juxVZlos25F53VRvwcN+1ELztW0BwCeWeawZMLc=;
	b=Bc0+VAiJOyU7ZU6gRFKN7Cn+fmAXQwhq7C/2uGPOe+us/OFxg5sKfKm+3b50tkxCr1AN
	 Oc1eA93MlNlbA0R4VC/kYH/M89vTPJJFjG7rI+l/9fBclxxVpDpgzAUXBg0nmdWycCuzw
	 JqumKamhIMgnAPzXocALXbq+3dXhbHKmiBFHHdzTJdGfksGeYItWtthLilNbE6DBkmFqQ
	 1IxKHhknIUueZa4ls8aJU0NC+LUTgAl7HqC/qgK/lleFeEIp+vrsUC8GQ+htrFwsyVOFH
	 J3NIDXkpjMvY/JxzxFwqV2gqynrntt67bJocJxygGjODn+dqDun+MdIB4xTz8NkTHYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqpdZK8c;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0644606A31C
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 19:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0644606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LqpdZK8c
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9217fbf97fbso41163096d6.2
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 11:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672865; x=1797277665; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Q67juxVZlos25F53VRvwcN+1ELztW0BwCeWeawZMLc=;
        b=LqpdZK8cSxuvoCEw1vLS948nwhgQjLVW784LN00MyL5dx+N5azwNUlpPDIvY5zZUbs
         hAU8waCcxY1Yc/6KqOs0QCOiKp+icNe8cHIiI52xxIfUrfbDuMzcohHRFHrEPIvhGyUm
         wEROeiv9MpcTL4Tg4KywyAfL4ZUc4boyr7omdt+lcVDf3ZYZliiun0JGuwgBS77ukJav
         NcLzVgPMf7BlSJPh7MBBBWyytxY8XEOLSSq60jcpvIxD+6aUL0SOKTgsbPdJHaqIFDsT
         VP/NfVDSHNRTtays5S1aHReABoD9mCSkaOjjrS7MqPZz0O68BgHAiZ+KMan6kCPbSH+g
         ELlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672865; x=1797277665;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Q67juxVZlos25F53VRvwcN+1ELztW0BwCeWeawZMLc=;
        b=rZkoQ/iHxYjQ/5mD2tLO1042xC2GzJaa+/oehz22AaJ6o9GG29B4Lqk+FbHOWtJ675
         asn3wIT1v8iubXy1ksThBUZrBNcWXCn4gRpYF6tjCYjtsV393pei+dxiUo5i7qHVtL/8
         Gcy4RyDpJyxCy9KMM2TMdHv+Z7wPC9IOG0UuZ/vTODKldZbPhr9Jq4/gP1fXLtneoO6X
         VNMy03d4NpsRUSGUp74Oj+FfGkiGExjn7I89sryNzSeE+u/motq7c3uOqLuMXL7q8wOA
         /7bDUmhjVoiaKkniOiycKBYH5Fx1LMCCb3CzTQfJyd+uhoZTg1UolRC2bYVvhj3CKsuf
         dKyA==
X-Gm-Message-State: APuU4Z8alGMb/wEwny+qtszBpzcvOB13bhDCSfs/rGQSy0zwVxRv1PRW
	qn1d+2qRq4CVxBQXebsVfgFtalySFVTZyq/G6VnQ6HTJogegFT8FnZzvokMBgRfI
X-Gm-Gg: AZFdTZe4Xf9GC8+Ji/DYQudM4odds5+x0DIvsLY6nWP0ktM/sp36z6aAxMxL4gm7vF7
	gIGgRLSdX73On2Ks5hEoJ8rFbjxN5ChPe/X4jPcM+3NHe4Tyy7CdVHX/4bEsozlf0gZw38RhsCH
	j0ZdVe51x6v+BZoCybH7HjNyFf9Uaejhd9qpDyZ1F9+GOb+WK/ldls3ReOR3Bz0vyAuqct5XO0u
	FT6AhC4LMgq2B7DfjU+vu2yc8Zlj6tGaBnjB6OzIzPHLN7jN8msHDmXapSiq6PQtpm9nd9QiUby
	gXL55u5lYRLxiOqXXvJSwpkr7CXTq5dKQR+JW7LKklRvyk5Twqi/iPTFv3XFlNjTHbziVkyEJRv
	xed7Vc4R1nxMm3y0J02whfnEXRoKhTvYkDWLZdhncnkLskMkY5zb62uXSo0+cUI0MgmiH0UPKEX
	lrChAcBYbk2O6D47MrABDS+tuDtw4A239AjM9dhmFDwvgoKRmzr3+FoRWwprj+xZk5Ij1Upf7yw
	jhGbjYRNwgOwnRjlGGehWMVp+L9GzM7+wb5q/lLtjEKzBa3SuMTWrGu7BRX75dDwKhrBbFFna84
	ovxwGCiTN78JwmcWBGKX2jsymlvjyS2s0B3iM8HU88Vdv9E0teJzL91xq8tQ7KEEILXaHUejeQz
	GGAwzjJKnxY+NY0UrAh6unyFvqNohViZos23ogCv4uLyYUiLFlh9XIjAGTqcDydUmMJVqm+Bn8q
	Ari1W2JEudiXc6ojm706kXBC2PCjCYe5C82avde10vWHuJ2TgORQ14BjvU33MQHn09PLM=
X-Received: by 2002:a05:6214:21c3:b0:914:4bd3:d984 with SMTP id 6a1803df08f44-921e247927bmr177680576d6.34.1796672864604;
        Mon, 07 Dec 2026 11:47:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05801f1sm97158796d6.23.2026.12.07.11.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:47:44 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: paul@paul-moore.com,
	omosnacek@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2] tests/mmap: test MAP_SHARED_VALIDATE flag
Date: Mon,  7 Dec 2026 14:47:25 -0500
Message-ID: <20261207194725.116921-1-stephen.smalley.work@gmail.com>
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
 tests/mmap/mmap_hugetlb_anon_shared.c     | 25 ++++++++-
 tests/mmap/mprotect_file_shared.c         | 30 ++++++++---
 tests/mmap/mprotect_hugetlb_anon_shared.c | 26 +++++++--
 tests/mmap/test                           | 64 +++++++++++++++++++++--
 5 files changed, 136 insertions(+), 21 deletions(-)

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
index d1e5465..bedadae 100644
--- a/tests/mmap/mprotect_file_shared.c
+++ b/tests/mmap/mprotect_file_shared.c
@@ -5,31 +5,47 @@
 #include <fcntl.h>
 #include <sys/mman.h>
 
+void usage(const char *progname)
+{
+	fprintf(stderr, "usage: %s [-s]\n", progname);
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
 		perror(argv[1]);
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
index b7cd56a..79b0b0b 100755
--- a/tests/mmap/test
+++ b/tests/mmap/test
@@ -3,7 +3,7 @@
 use Test;
 
 BEGIN {
-    $test_count            = 30;
+    $test_count            = 36;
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
@@ -91,6 +98,14 @@ $result = system
   "runcon -t test_no_mprotect_anon_shared_t $basedir/mprotect_anon_shared 2>&1";
 ok($result);
 
+$result =
+  system
+  "runcon -t test_mprotect_anon_shared_t $basedir/mprotect_anon_shared -s";
+ok( $result, 0 );
+$result = system
+"runcon -t test_no_mprotect_anon_shared_t $basedir/mprotect_anon_shared -s 2>&1";
+ok($result);
+
 if ($test_devzero_checking) {
 
     # Test success and failure for mprotect /dev/zero.
@@ -100,6 +115,12 @@ if ($test_devzero_checking) {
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
@@ -139,6 +160,12 @@ ok( $result, 0 );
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
 
@@ -149,12 +176,21 @@ if ($test_exec_checking) {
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
@@ -164,6 +200,12 @@ ok( $result, 0 );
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
@@ -206,6 +248,12 @@ if ($test_hugepages) {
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
@@ -214,6 +262,12 @@ if ($test_hugepages) {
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

