Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492147;
	b=lgCkfP1AVrgEopHKM/COMjtMOUme76H59pJP05A42HCbaz5FIBBWzX9ehNkp6Yz5NiWt
	 fsL3BM+mkqHcdoS8htLR4yHh2FB4NqydBHIghn0FNz32ha2aoddE5j6vMFRNG+M7vjti+
	 /CrW5eFaueKLzEoAVJxChTdDPrsysyuaNN049WMmuIs0/qXEs3zkm9gMnVT56pRkEAtB7
	 /yZPc+oaKU/VXco7QgTfVUi5zvERQBmNSrJW9UwDR2f7VkKCCRfHuMvQ5jEhY3nvrs1pt
	 Y52AhE8qwPQwDZMmyW8DdZ4J5XKQPgXHcAfeZki2f19YmASQMHIdeOMoqq/fU1HsVGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUyZUrJpgatm1tKaQL3uNmYkx+Xv5C5PUI3+cUI1AgY=;
	b=xWbads1guqap0RWf/LJoeMbHLx2XeJTRx1gjvjTsjpKO38D1qMH9Ej3UrRfdtrJbRCnd
	 KNnuCI4hEKnXuzMDO6CI1ePWWZVn3ZuSd8c+npYXXq6/DndagRv0yjU39qwLBtRVq8vEm
	 powjNVuOdfJeWf1eqNnwMJmOil2IEE74Pm7dJcHa0PM54RyMLHkXiRu5x+4Bg5ZxEhau1
	 3224UKCp1YWETzALH9WfMjyzUP0PPCeCXi2z0jfE/H7HYpYdlpgzRoeNCuRPfUWB0cE8O
	 q+USlUNFzm4B6zjMJA+1gXTZWjOKP/ZObAFOnB6vcMobBLl/cdqq4jNpQL5nd3GnTNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOTV8LWd;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5DD606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5DD606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOTV8LWd
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-951589aea94so579492685a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492146; x=1799096946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUyZUrJpgatm1tKaQL3uNmYkx+Xv5C5PUI3+cUI1AgY=;
        b=eOTV8LWdEALwP8CkS8pgC1300oQVSv4uNn4P054fQm3K4Sjapf/fnMSaQB6RKtErmY
         zcttqfQjnt2bmqJynx7cyie/rt8FUFXkaYEJwli7JA+B/hUz97ZCWE4RwhrbZCThLzMa
         kWochwC0FpPiZNNt09miQ7yGTUnDTx/2QlYNyAeg7H68icwXdygemXLy2KO5bbYgtu/5
         be5G1kUYsrRQV3LpVnvesi4n8+H6/FMGr9+8Wo0n+sS0X44ZLPiUcMWfilqUzdfU7ZKS
         vKQC4grmSoAHMAy8KKqmL3miDdE+dQVUJX5Uzgxm08foNRgfOyvqvOo7duUawsxrB45s
         2vrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492146; x=1799096946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iUyZUrJpgatm1tKaQL3uNmYkx+Xv5C5PUI3+cUI1AgY=;
        b=Aq3wTy7T34nx9e7hbHsWOTzUWgk/rxb6YQ6hF56h4/ibkf75EwYtnpPjNgR/hiJVFs
         Uo4S4VX1HqzCLFMxQTP7Mtr+Nd+D/WgOcwLAmY9US1OzY1bXSG7ydZxcQ3KgiS1keXOv
         uImq74Oddg77D+zpiA9PxVIEp+vCDJwXeln/d3nupdI6mr7MvFLQWzDe/Nktdl2Y1kSL
         oMXM8gIFZdnaCPnEwoBcULE4xzrav473r/zGQJP58zi9r9t4/AIjBHDYXHKjYlYgjeHs
         QXVw+0Qj41+j7Cm3dgpJBLKNb4lvKnc/G4EaT3fiJUeWZGIUFCB9TkADkr3bmVZp868F
         aMXg==
X-Gm-Message-State: AB4q+uEYZjgOi7hnl1QaaDNow2BdqJkfZQyB+DcHQ4mXdvoGHdojfJ1a
	SuWuxxLLMVVD7V1yhaV1lRK2JZ+80yRPoZZhbaj4yUCDrJkjsP8zSYEwQa0BIQUE
X-Gm-Gg: AZFdTZeYQAJpmcuywDMixGfsmY1o+ATEPM5PkWYuvCeHph0OFFiTEXG6NhMNjgLEEDZ
	AyPUqL08ASktRNcIb7XNLqgRcWHEWzUOgmCjIEMlXbQXJMxd617CGWoM5l0q+Wjd3/QPksoMTjG
	jM+UMX8Awz4oVU3h8dJa5uKyGm0KCcHBp62OqG5UrgP60vclwPKGUVEMEYgQVE9WVT5/L/QoAGj
	MkU7Zw2Ugie5LC2GUWj8XnK0tzEQwYDJu/Hih1ZZzd6lUbEcUUjMmPRZrE59hsvh9SXzUX7vz+G
	DzzB6b5glfKBSOsN/XmuaEhMSPpX5M7tFddSToxXSz7LFBBb5KXuBs04H1ZBWd+4ryxL34VP6dh
	erpvozza391FZmvnua+j1AzCIWHUXjHp6ZvdUg9xiV2xQfplS2Iza0xl0VnnKPlcgpVwvx8lXFL
	MOpAmQMSbk2kC0zhmjd3Gb8RIGg7YskyUCCsEWfOdZfdcNsp6AgJtP0bLzK+ywu5s9xs5svJWjj
	5JFi4AmLWwSr1IFUKDjDGmT2Cr28aajs2ESNc8xSTLwruLpymyU4RqeQCy710PDRIKZ2xqfoRot
	w1bxvZTDtwAkXVLhPyK8+6rBgAhMfymUHh8TK8pHfcX+0cLAALbY1gj9eqlIpD4VaXAm/wlcLbr
	P7E+JLKNnjIbfkulB4NlZAMCojeuJycBgCEvdHhlgPe1i8H5DP/OawWhdkRRfSgGQq+HQvS+Ba0
	VKBcVQQ6IvbVllFrIDzgI7CRNRLgTzS6KfnNWRZ0Up/Yt3JUcG6+b5QV1wFpxZXg5B2e1A
X-Received: by 2002:a05:620a:4448:b0:953:1304:ad1f with SMTP id af79cd13be357-95628aaaf3fmr3768699085a.1.1798492146410;
        Mon, 28 Dec 2026 13:09:06 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 195/423] libselinux: report EINVAL for a damaged file_contexts.bin, not ENOENT
Date: Mon, 28 Dec 2026 16:02:26 -0500
Message-ID: <20261228210648.3758819-195-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

selabel_open() fails with ENOENT if a compiled file_contexts file has
no text file next to it and cannot be loaded because its data is
damaged, e.g. cut off. load_mmap() rejects most malformed data without
setting errno, and open_file() has looked for the text file before, so
that errno still holds the ENOENT of that lookup. The caller is told
that there is no such file, for file_contexts.bin as for the .bin of a
.homedirs or .local file.

Up to e073fdc3ff26 that errno also made selabel_open() go on without a
.homedirs or .local file whose .bin was damaged. Since then
process_file() tells by its result whether a file is missing, but errno
was left as it was.

Clear errno once a file is open, so that it is EINVAL for such a file.

A .bin that is cut off at its start, with no data left, is not rejected
at all. fcontext_is_binary() finds no magic number to read and takes the
file for a text file, and a text file without entries loads. A newer
file_contexts.local.bin of zero bytes thus stands in for an intact
file_contexts.local, and an older one for a file_contexts.local that is
malformed; with no text file, selabel_open() goes on without the entries.
Nothing is logged. This is older than e073fdc3ff26 and does not depend on
errno.

Reject an empty .bin that open_file() has found next to the file that it
was asked for, with EINVAL and a message, like a .bin in the old format.
process_file() then tries the text file, and fails with EINVAL if there
is none that can be used. An empty file that the caller names is still a
text file without entries.

test_optional_files has cases for a .bin that is cut in half, and for an
empty one: alone, next to an older text file, and next to a newer text
file that is malformed.

Reference: ANT-2026-E9UWFB5J
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c            | 22 +++++++++++++
 libselinux/tests/test_optional_files.c | 44 ++++++++++++++++++++++++--
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index 7902216d60e7..db5d85f228c6 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -1352,6 +1352,21 @@ static FILE *open_file(const char *path, const char *suffix, char *save_path,
 		return NULL;
 	}
 
+	/*
+	 * A compiled file has a header at least. A .bin without data, found
+	 * next to the file that was asked for, was cut off at its start: it
+	 * is not a text file without entries, which would be loaded in place
+	 * of the text file. The caller tries that one next, if there is one.
+	 */
+	if (found == &fdetails[1] && sb->st_size == 0) {
+		COMPAT_LOG(SELINUX_INFO,
+			   "%s:  Empty compiled fcontext file, skipping\n",
+			   save_path);
+		fclose(fp);
+		errno = EINVAL;
+		return NULL;
+	}
+
 	return fp;
 }
 
@@ -1455,6 +1470,13 @@ static int process_file(const char *path, const char *suffix,
 			goto failed;
 		}
 
+		/*
+		 * open_file() looks for the file and for its .bin. If one of
+		 * them is not there, errno still says so, which is not what
+		 * is wrong with the other one if that cannot be loaded.
+		 */
+		errno = 0;
+
 		staged.root = calloc(1, sizeof(*staged.root));
 		if (!staged.root) {
 			rc = FILE_ERROR;
diff --git a/libselinux/tests/test_optional_files.c b/libselinux/tests/test_optional_files.c
index a383319aa176..1362cdc4127a 100644
--- a/libselinux/tests/test_optional_files.c
+++ b/libselinux/tests/test_optional_files.c
@@ -13,6 +13,7 @@
 #include <sys/mman.h>
 #include <sys/stat.h>
 #include <sys/wait.h>
+#include <time.h>
 #include <unistd.h>
 #include <selinux/label.h>
 #include <selinux/selinux.h>
@@ -243,6 +244,10 @@ enum problem {
 	MAP, /* no permission to map a .bin */
 	MAP_ERROR, /* a .bin that cannot be mapped for another reason */
 	MAP_OOM, /* ... because memory ran out */
+	DAMAGED, /* a .bin that is cut off, without a text file */
+	EMPTY, /* ... that is cut off at its start */
+	EMPTY_NEWER, /* ... next to an older text file */
+	EMPTY_OLDER, /* ... next to a newer text file that is malformed */
 	BIN_MODE, /* no permission to open a .bin, without a text file */
 	BIN_LOOP, /* a .bin that is a link to itself, without a text file */
 	MALFORMED,
@@ -284,7 +289,7 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 	if (subs)
 		text = problem == MALFORMED ? "/probe /other\n/a*b /c\n" :
 					      "/probe /other\n";
-	else if (problem == MALFORMED)
+	else if (problem == MALFORMED || problem == EMPTY_OLDER)
 		text = "/probe\t" LOCAL "\n/malformed\n";
 	else if (problem == BAD_CONTEXT)
 		text = "/probe\t" LOCAL "\n/x\t" INVALID "\n";
@@ -300,6 +305,17 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 			     problem == MAP_ERROR ? ENODEV :
 						    ENOMEM;
 	}
+	if (problem == DAMAGED) {
+		struct stat sb;
+
+		compile(file);
+		assert(stat(bin, &sb) == 0 && sb.st_size > 16);
+		assert(truncate(bin, sb.st_size / 2) == 0);
+	}
+	if (problem == EMPTY) {
+		compile(file);
+		assert(truncate(bin, 0) == 0);
+	}
 	if (problem == BIN_MODE) {
 		compile(file);
 		assert(chmod(bin, 0) == 0);
@@ -308,8 +324,19 @@ static void run_case(const char *suffix, enum problem problem, bool explicit,
 		assert(symlink(bin, bin) == 0);
 	/* The file that fails is the .bin, and the last one that is tried. */
 	if (problem == MAP || problem == MAP_ERROR || problem == MAP_OOM ||
+	    problem == DAMAGED || problem == EMPTY || problem == EMPTY_OLDER ||
 	    problem == BIN_MODE || problem == BIN_LOOP)
 		blamed = bin;
+	if (problem == EMPTY_NEWER || problem == EMPTY_OLDER) {
+		const struct timespec times[2] = {
+			{ .tv_sec = time(NULL) - 60 },
+			{ .tv_sec = time(NULL) - 60 },
+		};
+
+		put(bin, "");
+		assert(utimensat(AT_FDCWD, problem == EMPTY_NEWER ? file : bin,
+				 times, 0) == 0);
+	}
 	open_path = file;
 	if (problem == OPEN)
 		open_error = ENFILE;
@@ -411,6 +438,19 @@ int main(int argc, char **argv)
 			run_case(suffixes[i], MAP, false, v, EACCES);
 			run_case(suffixes[i], MAP_ERROR, false, v, ENODEV);
 			run_case(suffixes[i], MAP_OOM, false, v, ENOMEM);
+			/* Not ENOENT for the text file that is not there. */
+			run_case(suffixes[i], DAMAGED, false, v, EINVAL);
+			run_case(suffixes[i], DAMAGED, true, v, EINVAL);
+			/*
+			 * Nor is a .bin without data a text file without
+			 * entries, to be loaded in place of the text file.
+			 */
+			run_case(suffixes[i], EMPTY, false, v, EINVAL);
+			run_case(suffixes[i], EMPTY, true, v, EINVAL);
+			run_case(suffixes[i], EMPTY_NEWER, false, v, 0);
+			run_case(suffixes[i], EMPTY_NEWER, true, v, 0);
+			run_case(suffixes[i], EMPTY_OLDER, false, v, EINVAL);
+			run_case(suffixes[i], EMPTY_OLDER, true, v, EINVAL);
 			/* A .bin that cannot be used, and no text file. */
 			run_case(suffixes[i], BIN_MODE, false, v, EACCES);
 			run_case(suffixes[i], BIN_MODE, true, v, EACCES);
@@ -425,7 +465,7 @@ int main(int argc, char **argv)
 			run_case(suffixes[i], MODE, true, v, EACCES);
 			run_case(suffixes[i], OPEN, true, v, ENFILE);
 			run_case(suffixes[i], MAP, true, v, EACCES);
-			cases += 16;
+			cases += 24;
 		}
 	}
 	/* Only a handle that validates its entries looks at the contexts. */
-- 
2.56.1

