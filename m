Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492047;
	b=5UsS9Xu9dXgJtJq8nEPqIywo2qvKuBNz38ek0jEDOb6zokYaF1QusNa5mKGSlxaHDZeX
	 j/nisNRnDoGluhnyHniA8K6AhF8QVWjfCKU0NNb8pWfkJZgDgJ2pUW1uVP1p/4iFD12Tk
	 zPwfymrq5Uu52OV5y04REJGk60srXlSJPkJCKM4KIaxNhZorGlOFgvML0ZolZ0roXj4b1
	 du4nKnj8M0pfqFj6Tq//PD76ZTjEdLVJ7zOYrXnnqdhpHBmv+UxPRaVumHb9GDCEPS57S
	 DelL7aEDZKMbTRxgXo9GjXsZ3c4EMBk9EbUNwZ4Uiqbubf42om+HAMw8sHQupzzPZAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fkKP6Zowige7NXBuzd/057uWlD4lDrl+SMABMaYSyTM=;
	b=DQLdK6YSePLkMEnrwh2259GEAkbPx3hVYVaQnCI6GEvM9y8HweUyokzkUGB+s1vlIk38
	 MYN5ymn/2fCcDzL8nF1pujC53he058Y/dO8qg+RpVVDxzMuRrYWCPmrTg7mhoReskPsdF
	 yscoHMLMHV4btQZjJp6j7ytZrTpn+cApkIURwqUKcFzRZRgKg4hGmxcYzNpK8P+rSEamU
	 mW5R4nJpi+bwhNJjyBYu7NBESdjboreM9f7ZFz+k2ELfVPs+FI049TeJ6oD4sIVtewjj/
	 lIWXG8p1oqDuwNE3mYLYkx6NMD3ap/mGWBP4hEf0LLMx+T/TusV3vglK0jXTvD70W1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acG3atei;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FEB606A683
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FEB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=acG3atei
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93a40a9a01aso761919285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492045; x=1799096845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fkKP6Zowige7NXBuzd/057uWlD4lDrl+SMABMaYSyTM=;
        b=acG3ateiJL8RybeHWGzd+80PZEY1jX+xsgwT4zWGwtkbEnaGck5IYCLsN4+8bjjmnj
         u1b1rkQmWCUHA+pkNIHhVUKJGuO8iyFaFaokTFYIaS1SS37unxZX9S8DYUCFlJkf1/+C
         8ureGZJ8ioES7R1DhVGaorfpQkBDlreAsNnrOOU6s7Vw+kph8yxSa8lZe5LeXY7sL6SC
         JRvNW8uPj9TVm9I5J+KIFLmQE/b5JiDsFN04gizY2m8ykeZe0mMrLI3q/lrJtRpoUjcY
         mAcfDGWP0wOeyzc8JYfymtJZxitnEjJM8K763Gnr0dHJ2EHyceJohtAEDjrYyBPZyHpf
         4iXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492045; x=1799096845;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkKP6Zowige7NXBuzd/057uWlD4lDrl+SMABMaYSyTM=;
        b=n6onPcjjqD77nbTb/ZwYggRD3gO6i/NXj/dDHIOoVs4cDVJCDvt2SPRzkK7hKWkHjf
         er7PTDMtdgys6DD3OkOyQLXwJINuMUHr1hM7cvnUE1AuS6n26AFF8UNIlm0X4vMxG3cu
         Z56LTU9dov+Fwbk41tCsTQs1NTzhi+kUegOoO/tu+fiy53Jaa71Bdk+vSKiexewKkJQA
         Aai5t/Zh0ufNjAgeKq3elEwv7lunD/uGxg9wL6xOaqGKkbzdbEZglKyunRr0aOgd0Eoy
         MLRI5wEW5QoDJJ26b3tnWZRgT3GEpjZ//M6lhdvZahBWZLIJUJnxV8X/D3Yv4oqiKbaB
         miWg==
X-Gm-Message-State: AB4q+uHw6yQ/k+n/PZD+JxmNRQsDd0mKnVxbNOmFqrAJqCDd7dFuXkEy
	7bYYlah6vSMuBpbdbpUa5hn2DMVy6RT+ZPNf9bdrHh+wNzU6grBl7d9t5ejPCW97
X-Gm-Gg: AZFdTZc0NdqSDPTzK6eGFjwnmhpW5XemuCN6rk8UIuAGuzvalekvbeLbvwbVdh7ujkB
	xXOX8+B1v0+2yrhflqdoYrQE1S3fvVjXBzza9V7U9+f97fSvclEVd7Iie3c+ik244BKiazcNiXk
	Qd2MiO8ZJO2lYqUsINEETB41ezusICskzCCjTfJUygmACm+ztFc+DwjVYPga7QxNxddR32nY0Wn
	zlC2g/q3qZii7yKIpj6nGh5xYxw6tQuYVbHdmFatpuMcDIV8QwEb2xfN84mzr+XAvSeO2cttBa/
	DvC4OgyVlJiBZn0DV1Ha2Wzq7PoFuRsVbUznKrDoRwCJa0XZAQUboToqkrHqoRUXDeS/3/dk9Uc
	pDnXH+SRGWZu/YBsAUhAOvv7F2MOqneF4JnClN1QW2zEbmDyEGC5oKhaMttV7gld/Nx1aqfYSaD
	gAhADFS4HqwoCUlAR5IVJBccgVhZx5a/4EEyq8/M7rjCrWRRWK5/fUO4A4xLF3EddEQMRPqffED
	nUfAzlfMhgTaulNhmArbi084921A7CszZpjR3uvrsCoi1LFn4hZX53qhYe6LbqdU8ujF3GANoyw
	y0XV5apOV7EilihTfOzU7KSFucIfrVZVg9rceGaXQiQwebMBDvLk5Wf7BmSxmKesENykMgMY4uX
	JqL1RS8nI2m9EA372UgEBSEmV6DGfBq8Xo4N80dJd4VZcXqznD62o3z+kifHyq1OElQTU2RuCBe
	0Y6wOcleHFRzxWBDoU3Bw0EMMPnJbqp5F3bOLeIU0Nvt2csLdLWbHANQit5yYa5dTQKzyI
X-Received: by 2002:a05:620a:44c2:b0:949:8ee5:6faa with SMTP id af79cd13be357-95628c99974mr3358077185a.4.1798492045077;
        Mon, 28 Dec 2026 13:07:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 025/423] setfiles: only follow the links of root and of the caller for -e
Date: Mon, 28 Dec 2026 15:59:36 -0500
Message-ID: <20261228210648.3758819-25-stephen.smalley.work@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit 1dca2c899184, setfiles and restorecon also exclude the
directory that realpath(3) finds for the name given with -e, so that
"-e /home" works where /home is a link to /var/home. realpath(3)
follows every symbolic link. If a user owns a directory that an
excluded name leads through, e.g. the administrator excludes
/home/alice/big, that user can put a link to /etc, or to the tree that
is relabeled, in its place, and the relabel then leaves that tree out
without a message and with exit status 0. This also applies to the
entries of fixfiles_exclude_dirs, which fixfiles passes with -e.
Before that commit such a name excluded nothing.

Resolve the name in setfiles itself and only go through symbolic links
that belong to root or to the caller, wherever they are found on the
way, also in the target of another link, and only where no other user
can replace them: in a directory of root or of the caller that others
cannot write to, or that has the sticky bit. If another link is in the
way, print a warning that names it and exclude only the name as given,
as before commit 1dca2c899184. Nothing changes for a name without such
a link. Say so in setfiles(8) and restorecon(8).

Such a user can also exchange the link at any time, e.g. a link of the
administrator in a directory of the user for one of the user's own
between the look at its owner and the reading of its target. So open
each name of the path once, in the directory that the walk has reached
and without following a link (O_PATH | O_NOFOLLOW), and take the owner
and the target from that descriptor: the link that is read is the one
that was looked at. A target that does not fit the buffer is an error
instead of being cut off.

fixfiles resolved the entries of fixfiles_exclude_dirs with realpath(1)
before it passed them on, so setfiles got the directory that the link of
another user leads to, and fixfiles also left out the mount points and
the files found for -N, -B and -C below it. Resolve the entries in
fixfiles by the same rule. A shell cannot look at a link and read it in
one step, and does not have to, as nobody else can exchange a link that
is followed. It enters the directories of the path one by one and
checks each to be the one that it looked at. It tells a link by the
mode that stat prints, not by the name of the file type, which is
translated. For a link that is not followed it prints a warning and
passes the name as given, which setfiles and restorecon resolve
themselves: with one rule in both, they do not follow that link either.
Say so in fixfiles(8).

Add cases to test_setfiles_alt_root.sh: a name with "..", which the
new code handles itself; links of the caller in a directory that
everyone can write to, with and without the sticky bit; and the link of
another user, given directly, through a directory link and through a
link of the caller. The last need a second user: they run as root, or
in a user namespace with the subordinate user IDs of the caller, and
are skipped where neither can change the owner of a link, as in a user
namespace that has no capabilities. They fail without this change.

Add the same cases to test_fixfiles_exclude.sh. The arguments that
fixfiles passes do not show what setfiles and restorecon make of them,
so for these cases the stand-ins of the test go on to run the setfiles
of the build, as setfiles and as restorecon, and the test looks at what
they report for a file in the directory that the link leads to. The
link that is followed is also resolved with a stat that prints
translated file types. "make test" builds setfiles before this test
now. distinct_context() moves from the bind mount test to
setfiles_probe.sh for it.

Fixes: 1dca2c899184 ("policycoreutils/setfiles: canonicalize the -r and -e directories")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   2 +-
 policycoreutils/scripts/fixfiles              |  85 ++++++++-
 policycoreutils/scripts/fixfiles.8            |   4 +
 policycoreutils/setfiles/restorecon.8         |   4 +
 policycoreutils/setfiles/setfiles.8           |   4 +
 policycoreutils/setfiles/setfiles.c           | 178 +++++++++++++++++-
 policycoreutils/tests/setfiles_probe.sh       |  27 +++
 .../tests/test_fixfiles_bind_mount_exclude.sh |  28 ---
 .../tests/test_fixfiles_exclude.sh            | 144 +++++++++++++-
 .../tests/test_setfiles_alt_root.sh           |  59 +++++-
 10 files changed, 498 insertions(+), 37 deletions(-)

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 20215c07850e..93c5bcc44603 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -14,8 +14,8 @@ all install relabel clean:
 TEST_LD_LIBRARY_PATH = $(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}
 
 test:
-	bash ./tests/test_fixfiles_exclude.sh
 	(cd setfiles && $(MAKE) setfiles)
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_exclude.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
 	(cd newrole && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 936c251d81e5..7a22bdc96e19 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -91,6 +91,79 @@ selinux_resolve() {
     return 1
 }
 
+#
+# Print the canonical name of the absolute pathname $1 as realpath does, but
+# only go through the symbolic links that setfiles and restorecon follow for
+# -e: those of root and of the caller, in a directory of root or of the
+# caller that no other user can write to, or that has the sticky bit.
+# Whoever owns or can write to a directory on the way to an excluded one
+# could otherwise have any directory left out, with a link to it in place of
+# a name.  This is the rule of resolve_exclude() in setfiles.c, which gets
+# the names that are not resolved here as they are: keep the two the same.
+#
+# A shell cannot look at a link and read it in one step.  It does not have
+# to, as nobody else can exchange a link that is followed.
+# Each directory on the way is entered and then checked to be the one that
+# was looked at, and the names in it are looked up from there.
+#
+# Returns 1 and prints the name of the link if such a link is in the way,
+# and 2 if the name cannot be resolved.
+#
+resolve_exclude() {
+    local rest=$1 out="" name info owner id type dir mode target links=0 me
+    me=$(id -u) || return 2
+    cd -P / || return 2
+    while :; do
+	rest=${rest#"${rest%%[!/]*}"}
+	[ -z "$rest" ] && break
+	name=${rest%%/*}
+	rest=${rest#"$name"}
+	case "$name" in
+	    .) continue ;;
+	    ..) cd -P .. || return 2
+		out=${out%/*}
+		continue ;;
+	esac
+
+	# The owner, the device and inode and the mode of the name itself.
+	# The mode is in hexadecimal: the name of a file type is translated.
+	info=$(stat -c '%u %d:%i %f' -- "./$name" 2> /dev/null) || return 2
+	owner=${info%% *}
+	info=${info#* }
+	id=${info%% *}
+	type=${info#* }
+	# S_IFMT and S_IFLNK
+	if (( (16#$type & 16#f000) != 16#a000 )); then
+	    cd -P -- "./$name" 2> /dev/null || return 2
+	    [ "$(stat -c '%d:%i' .)" = "$id" ] || return 2
+	    out=$out/$name
+	    continue
+	fi
+
+	dir=$(stat -c '%u %a' .) || return 2
+	mode=${dir#* }
+	dir=${dir% *}
+	if { [ "$owner" != 0 ] && [ "$owner" != "$me" ]; } ||
+	    { [ "$dir" != 0 ] && [ "$dir" != "$me" ]; } ||
+	    (( (8#$mode & 8#022) && !(8#$mode & 8#1000) )); then
+	    printf '%s' "$out/$name"
+	    return 1
+	fi
+	(( ++links > 40 )) && return 2
+	# $(...) drops newlines at the end of a name.  Keep them with a slash
+	# behind the one that readlink prints.
+	target=$(readlink -- "./$name" && echo /) || return 2
+	target=${target%$'\n/'}
+	[ -n "$target" ] || return 2
+	if [[ "$target" = /* ]]; then
+	    cd -P / || return 2
+	    out=""
+	fi
+	rest=$target/$rest
+    done
+    printf '%s' "${out:-/}"
+}
+
 #
 # Set the array EXCLUDE_PATHS to the directories listed in
 # fixfiles_exclude_dirs.  Always expand it quoted: the names may contain
@@ -99,7 +172,7 @@ selinux_resolve() {
 # walk, also below the temporary root of -M.
 #
 exclude_dirs_from_relabelling() {
-    local f i p
+    local f i p rc
     EXCLUDE_PATHS=()
     f=$(selinux_resolve fixfiles_exclude_dirs) || return 0
     # read drops the blanks around a name.  They are hardly ever intended.
@@ -113,8 +186,14 @@ exclude_dirs_from_relabelling() {
 	[[ ! "${i}" =~ ^/.* ]] && continue
 	[[ ! -d "${i}" ]] && continue
 	# $(...) drops newlines at the end of a name.  Keep them with a slash
-	# behind the one that realpath prints.
-	p=$(realpath -- "$i" && echo /) && p=${p%$'\n/'} || p=$i
+	# behind it.
+	p=$(resolve_exclude "$i"; rc=$?; echo /; exit $rc)
+	rc=$?
+	p=${p%/}
+	if [ $rc = 1 ]; then
+	    echo "fixfiles: $p is a symbolic link that another user owns or can replace: not excluding the directory that $i leads to" >&2
+	fi
+	[ $rc = 0 ] || p=$i
 	EXCLUDE_PATHS+=("$p")
     done < "$f"
 }
diff --git a/policycoreutils/scripts/fixfiles.8 b/policycoreutils/scripts/fixfiles.8
index 4b0663af77e3..a0a6e4455e0d 100644
--- a/policycoreutils/scripts/fixfiles.8
+++ b/policycoreutils/scripts/fixfiles.8
@@ -45,6 +45,10 @@ pathname per line.  Blanks at the start and at the end of a line are
 ignored; add a slash after a name that does end with a blank.  Apart from
 that, the names are taken literally.  If a name leads through symbolic links,
 the directory that it leads to is excluded.
+Only symbolic links that belong to root or to the caller are followed, and
+only where no other user can replace them: not in a directory that another
+user owns, or can write to without the sticky bit.  For any other link a
+warning is printed, and only the name as given is excluded.
 .P
 .B fixfiles onboot
 will setup the machine to relabel on the next reboot.
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 7382b4f71d75..81790690c38d 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -85,6 +85,10 @@ but operates in a slightly different manner depending on its argv[0].
 .BI \-e \ directory
 exclude a directory (repeat the option to exclude more than one directory, Requires full path).
 If the name leads through symbolic links, the directory that it leads to is excluded.
+Only symbolic links that belong to root or to the caller are followed, and
+only where no other user can replace them: not in a directory that another
+user owns, or can write to without the sticky bit.  For any other link a
+warning is printed, and only the name as given is excluded.
 .TP
 .BI \-f \ infilename
 .I infilename
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index b7304e352193..a86cc474deed 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -79,6 +79,10 @@ show what specification matched each file.
 .BI \-e \ directory
 directory to exclude (repeat option for more than one directory).
 If the name leads through symbolic links, the directory that it leads to is excluded.
+Only symbolic links that belong to root or to the caller are followed, and
+only where no other user can replace them: not in a directory that another
+user owns, or can write to without the sticky bit.  For any other link a
+warning is printed, and only the name as given is excluded.
 .TP
 .BI \-E
 treat conflicting specifications as errors, such as where two hardlinks for
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 22edbd64b162..f7ee71225e93 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -69,6 +69,175 @@ static void set_rootpath(const char *arg)
 	}
 }
 
+/* Symbolic links to follow in the name of an excluded directory */
+#define EXCLUDE_MAX_LINKS 40
+
+/*
+ * Whether nobody but root and the caller can put a name into the directory
+ * dirfd or take one out of it: it belongs to one of them, and no other user
+ * can write to it unless it has the sticky bit.
+ */
+static bool private_dir(int dirfd)
+{
+	struct stat sb;
+
+	if (fstatat(dirfd, "", &sb, AT_EMPTY_PATH) < 0)
+		return false;
+	if (sb.st_uid != 0 && sb.st_uid != geteuid())
+		return false;
+	return !(sb.st_mode & (S_IWGRP | S_IWOTH)) || (sb.st_mode & S_ISVTX);
+}
+
+/*
+ * Canonicalize the absolute pathname name like realpath(3), but only follow
+ * the symbolic links that belong to root or to the caller, and only where
+ * no other user can replace them: in a directory of root or of the caller
+ * that others cannot write to, or that has the sticky bit. Whoever owns or
+ * can write to a directory that the name leads through can put a link
+ * there, and could otherwise have any directory excluded, e.g. /etc.
+ * This is the rule of resolve_exclude() in fixfiles, which passes the names
+ * of fixfiles_exclude_dirs on with -e: keep the two the same.
+ *
+ * Such a user can also exchange what is there at any time. So each name is
+ * opened once, in the directory that the walk has reached and without
+ * following a link, and the owner and the target are those of the link that
+ * this has opened: no name is looked up a second time.
+ *
+ * Returns the canonical pathname, or NULL with errno set. If a link that is
+ * not followed is in the way, errno is EPERM and *link is its name.
+ */
+static char *resolve_exclude(const char *name, char **link)
+{
+	const int dirflags = O_PATH | O_DIRECTORY | O_CLOEXEC;
+	char *out = strdup("/"), *rest = strdup(name), *next = NULL;
+	/* one more than a target can have, to tell one that is cut off */
+	char target[PATH_MAX + 1];
+	const char *p = rest;
+	unsigned int links = 0;
+	/* the directory out, and what a name in it has opened */
+	int dirfd, fd = -1;
+	struct stat sb;
+	size_t len;
+	ssize_t n;
+	int saved;
+
+	*link = NULL;
+	dirfd = open("/", dirflags);
+	if (!out || !rest)
+		goto oom;
+	if (dirfd < 0)
+		goto err;
+
+	for (;;) {
+		p += strspn(p, "/");
+		len = strcspn(p, "/");
+		if (!len)
+			break;
+
+		if (len == 1 && p[0] == '.') {
+			p += len;
+			continue;
+		}
+		if (len == 2 && p[0] == '.' && p[1] == '.') {
+			/* out has no symbolic links: drop its last name */
+			char *slash = strrchr(out, '/');
+
+			fd = openat(dirfd, "..", dirflags | O_NOFOLLOW);
+			if (fd < 0)
+				goto err;
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			slash[slash == out ? 1 : 0] = '\0';
+			p += len;
+			continue;
+		}
+
+		if (asprintf(&next, "%s/%.*s", out[1] ? out : "", (int)len, p) <
+		    0) {
+			next = NULL;
+			goto oom;
+		}
+		fd = openat(dirfd, strrchr(next, '/') + 1,
+			    O_PATH | O_NOFOLLOW | O_CLOEXEC);
+		if (fd < 0 || fstatat(fd, "", &sb, AT_EMPTY_PATH) < 0)
+			goto err;
+
+		if (!S_ISLNK(sb.st_mode)) {
+			/* A name after it fails unless this is a directory. */
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			free(out);
+			out = next;
+			next = NULL;
+			p += len;
+			continue;
+		}
+
+		if ((sb.st_uid != 0 && sb.st_uid != geteuid()) ||
+		    !private_dir(dirfd)) {
+			*link = next;
+			next = NULL;
+			errno = EPERM;
+			goto err;
+		}
+		if (++links > EXCLUDE_MAX_LINKS) {
+			errno = ELOOP;
+			goto err;
+		}
+		/* the target of the link that was opened and looked at */
+		n = readlinkat(fd, "", target, sizeof(target));
+		if (n < 0)
+			goto err;
+		if ((size_t)n >= sizeof(target)) {
+			errno = ENAMETOOLONG;
+			goto err;
+		}
+		target[n] = '\0';
+		close(fd);
+		fd = -1;
+		free(next);
+
+		/* Go on with the target, then with what follows the link. */
+		if (asprintf(&next, "%s/%s", target, p + len) < 0) {
+			next = NULL;
+			goto oom;
+		}
+		free(rest);
+		rest = next;
+		next = NULL;
+		p = rest;
+		if (target[0] == '/') {
+			fd = open("/", dirflags);
+			if (fd < 0)
+				goto err;
+			close(dirfd);
+			dirfd = fd;
+			fd = -1;
+			out[1] = '\0';
+		}
+	}
+
+	close(dirfd);
+	free(rest);
+	return out;
+
+oom:
+	errno = ENOMEM;
+err:
+	saved = errno;
+	if (dirfd >= 0)
+		close(dirfd);
+	if (fd >= 0)
+		close(fd);
+	free(out);
+	free(rest);
+	free(next);
+	errno = saved;
+	return NULL;
+}
+
 /*
  * Exclude a directory. The excluded directories are matched as strings against
  * the pathnames to label, which SELINUX_RESTORECON_REALPATH canonicalizes, so
@@ -76,19 +245,24 @@ static void set_rootpath(const char *arg)
  */
 static void exclude_directory(const char *arg)
 {
-	char *resolved;
+	char *resolved, *link;
 
 	add_exclude(arg);
 
-	resolved = realpath(arg, NULL);
+	resolved = resolve_exclude(arg, &link);
 	if (!resolved && errno == ENOMEM) {
 		fprintf(stderr, "%s:  out of memory while excluding %s\n",
 			r_opts.progname, arg);
 		exit(-1);
 	}
+	if (link)
+		fprintf(stderr,
+			"%s:  %s is a symbolic link that another user owns or can replace: not excluding the directory that %s leads to\n",
+			r_opts.progname, link, arg);
 	if (resolved && strcmp(resolved, arg) != 0)
 		add_exclude(resolved);
 	free(resolved);
+	free(link);
 }
 
 /*
diff --git a/policycoreutils/tests/setfiles_probe.sh b/policycoreutils/tests/setfiles_probe.sh
index c2c78098645e..fe284cbcf8c2 100644
--- a/policycoreutils/tests/setfiles_probe.sh
+++ b/policycoreutils/tests/setfiles_probe.sh
@@ -9,6 +9,33 @@ canonical_context() {
     } 2> /dev/null 3<> /sys/fs/selinux/context
 }
 
+context_of() {
+    LC_ALL=C ls -dZ "$1" 2>/dev/null | awk '{print $1}'
+}
+
+# distinct_context DIR: print a context that differs from that of DIR, as
+# setfiles reports only what it would change, and that the policy knows, as
+# setfiles validates it with SELinux enabled.
+distinct_context() {
+    current=$(context_of "$1")
+    for candidate in "$(context_of /etc)" "$(context_of /usr/bin)" \
+        "$(context_of /tmp)" system_u:object_r:etc_t:s0 \
+        system_u:object_r:bin_t:s0; do
+        case $candidate in
+        "$current") continue ;;
+        *:*:*) ;;
+        *) continue ;;
+        esac
+        if [ -e /sys/fs/selinux/context ] &&
+            ! printf '%s' "$candidate" 2>/dev/null >/sys/fs/selinux/context; then
+            continue
+        fi
+        echo "$candidate"
+        return 0
+    done
+    return 1
+}
+
 #
 # host_limitation CONTEXT DIR: after setfiles has exited with $rc and the
 # messages $output, print why the host keeps it from reporting that DIR would
diff --git a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
index 80c8c8e7e2a7..aacc6705a9a8 100755
--- a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -39,34 +39,6 @@ mkdir -p "$tmp/fs/private[1]/keep" "$tmp/fs/private1/peer" \
 
 . "$BASEDIR/setfiles_probe.sh"
 
-context_of() {
-	LC_ALL=C ls -dZ "$1" 2>/dev/null | awk '{print $1}'
-}
-
-# distinct_context DIR: print a context that differs from that of DIR, as
-# setfiles reports only what it would change, and that the policy knows, as
-# setfiles validates it with SELinux enabled.
-distinct_context() {
-	local current candidate
-	current=$(context_of "$1")
-	for candidate in "$(context_of /etc)" "$(context_of /usr/bin)" \
-		"$(context_of /tmp)" system_u:object_r:etc_t:s0 \
-		system_u:object_r:bin_t:s0; do
-		case $candidate in
-		"$current") continue ;;
-		*:*:*) ;;
-		*) continue ;;
-		esac
-		if [ -e /sys/fs/selinux/context ] &&
-			! printf '%s' "$candidate" 2>/dev/null >/sys/fs/selinux/context; then
-			continue
-		fi
-		echo "$candidate"
-		return 0
-	done
-	return 1
-}
-
 if ! context=$(distinct_context "$tmp/fs/included"); then
 	echo "SKIP: found no valid context that differs from that of $tmp/fs/included"
 	exit 0
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
index 70f4aa47d43c..e7a08870c3ba 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -9,11 +9,15 @@
 # expands its arguments with glob(3).
 #
 # Run a copy of fixfiles that reads a scratch configuration and a scratch
-# mount table and runs stand-ins that record their arguments.
+# mount table and runs stand-ins that record their arguments.  For the
+# symbolic links that are not followed, the stand-ins go on to run the
+# setfiles of this build, which resolves the names that it is passed again:
+# what counts is what it visits.
 #
 set -u
 
 FIXFILES=${FIXFILES:-./scripts/fixfiles}
+SETFILES=${SETFILES:-./setfiles/setfiles}
 tmp=$(mktemp -d "${TMPDIR:-/tmp}/fixfiles-exclude.XXXXXX") || exit 1
 trap 'rm -rf "$tmp"' EXIT
 # fixfiles passes on the canonical names.
@@ -35,14 +39,26 @@ echo '/.* system_u:object_r:default_t:s0' > \
 	"$tmp/conf/targeted/contexts/files/file_contexts"
 echo '/old system_u:object_r:default_t:s0' > "$tmp/previous"
 
-# Record each argument in brackets, so that split names show.
+# Record each argument in brackets, so that split names show.  Then run the
+# real program, if the test has put it into $tmp/real.
 for name in setfiles restorecon; do
 	cat > "$tmp/bin/$name" <<-EOF
 	#!/bin/bash
 	printf '[%s]' "\$@" >> "$tmp/args"
 	echo >> "$tmp/args"
+	[ ! -x "$tmp/real/$name" ] || exec "$tmp/real/$name" "\$@"
 	EOF
 done
+# A stat that names the file types as one with a translation does.
+mkdir "$tmp/translated"
+cat > "$tmp/translated/stat" <<-EOF
+	#!/bin/bash
+	PATH=\${PATH#"$tmp/translated:"}
+	stat "\$@" | sed -e 's/symbolic link/symbolische Verknüpfung/' \\
+		-e 's/directory/Verzeichnis/'
+	exit "\${PIPESTATUS[0]}"
+	EOF
+chmod +x "$tmp/translated/stat"
 printf '#!/bin/bash\necho "0 /some/file"\n' > "$tmp/bin/rpm"
 chmod +x "$tmp/bin/"*
 export PATH="$tmp/bin:$PATH"
@@ -204,4 +220,128 @@ run check
 [[ $args == *"[-e][$tmp/fs/newline"$'\n\n'"]"* ]] ||
 	fail "newlines at the end of a name are lost: $args"
 
+# A link is only followed if it belongs to root or to the caller, and if
+# nobody else can put another one in its place: whoever owns or can write to
+# a directory on the way to an excluded one must not be able to have another
+# directory left out.  The name as given is still excluded.  setfiles and
+# restorecon have the same rule for -e.
+mkdir "$tmp/fs/open" "$tmp/fs/sticky" "$tmp/fs/kept"
+: > "$tmp/fs/kept/file"
+chmod 777 "$tmp/fs/open"
+chmod 1777 "$tmp/fs/sticky"
+ln -s ../kept "$tmp/fs/open/link"
+ln -s ../kept "$tmp/fs/sticky/link"
+ln -s open/link "$tmp/fs/to-open"
+set_mounts "$tmp/fs" "$tmp/fs/kept"
+warning="is a symbolic link that another user owns or can replace"
+
+# From here on, setfiles and restorecon are run as well, to see what they
+# visit.  setfiles reports it where the host lets it, with -F and a context
+# that the policy knows and that the files do not have.  restorecon goes by
+# the policy of the host, which may have no label for the file, and says so.
+visited() {
+	grep -q -F "Would relabel $tmp/fs/kept/file from " <<< "$1" ||
+		grep -q -x -F "Warning no default label for $tmp/fs/kept/file" \
+			<<< "$1"
+}
+. "$(dirname -- "$0")/setfiles_probe.sh"
+[ -x "$SETFILES" ] || fail "$SETFILES is not built"
+real=
+real_restorecon=
+if ! context=$(distinct_context "$tmp/fs/kept/file"); then
+	echo "SKIP: what setfiles visits: no valid context that $tmp/fs/kept/file does not have"
+else
+	printf '/.*\t%s\n' "$context" > \
+		"$tmp/conf/targeted/contexts/files/file_contexts"
+	note=$(probe_setfiles "$context" "$tmp/fs/kept/file" "$SETFILES" -n -F \
+		-v "$tmp/conf/targeted/contexts/files/file_contexts" \
+		"$tmp/fs/kept") || fail "$note"
+	if [ -n "$note" ]; then
+		echo "SKIP: what setfiles visits: ${note##*SKIP: }"
+	else
+		real=$(realpath -- "$SETFILES")
+		mkdir "$tmp/real"
+		ln -s "$real" "$tmp/real/setfiles"
+		ln -s "$real" "$tmp/real/restorecon"
+		if visited "$("$tmp/real/restorecon" -n -F -v \
+			"$tmp/fs/kept/file" 2>&1)"; then
+			real_restorecon=$real
+		else
+			echo "SKIP: what restorecon visits: it has nothing to report for $tmp/fs/kept/file"
+		fi
+	fi
+fi
+
+# check_followed - the link in the sticky directory is followed: the
+# directory that it leads to is excluded, by fixfiles and by setfiles.
+check_followed() {
+	echo "$tmp/fs/sticky/link" > "$tmp/conf/fixfiles_exclude_dirs"
+	run -F check
+	[[ $args == *"[-e][$tmp/fs/kept]"*"file_contexts][$tmp/fs]" ]] ||
+		fail "a link in a sticky directory is not followed: $args"
+	[[ $out != *"$warning"* ]] ||
+		fail "a link of the caller is reported: $out"
+	# The report of setfiles shows a directory that is left out.
+	if [ -n "$real" ]; then
+		[[ $out == *"Would relabel $tmp/fs/open from "* ]] &&
+			! visited "$out" ||
+			fail "setfiles does not leave out $tmp/fs/kept alone: $out"
+	fi
+	count=$((count + 1))
+}
+check_followed
+# Links are told from directories in every language.
+PATH="$tmp/translated:$PATH" check_followed
+
+# check_not_followed NAME LINK [COMMAND...] - with NAME excluded, the
+# directory that LINK leads to is relabeled, and LINK is reported.
+check_not_followed() {
+	local name=$1 link=$2
+	shift 2
+	echo "$name" > "$tmp/conf/fixfiles_exclude_dirs"
+	for mode in check "-N 2000-01-01 check"; do
+		rm -f "$tmp/args"
+		# shellcheck disable=SC2086
+		out=$("$@" bash "$tmp/fixfiles" -F $mode < /dev/null 2>&1) ||
+			fail "fixfiles $mode with $name excluded: $out"
+		args=$(cat "$tmp/args" 2> /dev/null) ||
+			fail "fixfiles $mode with $name excluded ran nothing"
+		[[ $args == *"[-e][$name]"* && $args != *"[-e][$tmp/fs/kept]"* ]] ||
+			fail "fixfiles $mode: $name is followed: $args"
+		# Its mount is relabeled: named to setfiles, or with a
+		# restorecon of its own for -N.
+		[[ $args == *"file_contexts][$tmp/fs][$tmp/fs/kept]" ]] ||
+			[ "$mode $(wc -l < "$tmp/args")" = "-N 2000-01-01 check 2" ] ||
+			fail "fixfiles $mode: $tmp/fs/kept is left out: $args"
+		grep -q -F "fixfiles: $link $warning" <<< "$out" ||
+			fail "fixfiles $mode: $link is not reported: $out"
+		# These arguments look the same if setfiles or restorecon
+		# follows the link that fixfiles did not.
+		seen=$real
+		[ "$mode" = check ] || seen=$real_restorecon
+		[ -z "$seen" ] || visited "$out" ||
+			fail "fixfiles $mode: $name: $tmp/fs/kept is not visited: $out"
+		count=$((count + 1))
+	done
+}
+
+check_not_followed "$tmp/fs/open/link" "$tmp/fs/open/link"
+check_not_followed "$tmp/fs/to-open" "$tmp/fs/open/link"
+
+# The link of another user takes a second user: root has one, and so has a
+# user namespace with the subordinate user IDs of the caller.  Either has to
+# be able to give the link away: a user namespace may come without the
+# capability for that.
+real_unshare=$(PATH=${PATH#"$tmp/bin:"} command -v unshare)
+two_users=
+[ "$(id -u)" = 0 ] || two_users="$real_unshare --map-root-user --map-auto"
+ln -s kept "$tmp/fs/planted"
+ln -s planted "$tmp/fs/to-planted"
+if $two_users chown -h 1:1 "$tmp/fs/planted" 2> /dev/null; then
+	check_not_followed "$tmp/fs/planted" "$tmp/fs/planted" $two_users
+	check_not_followed "$tmp/fs/to-planted/" "$tmp/fs/planted" $two_users
+else
+	echo "SKIP: the link of another user: neither root nor a user namespace can change the owner of a link"
+fi
+
 echo "PASS: fixfiles excludes directories literally in $count modes"
diff --git a/policycoreutils/tests/test_setfiles_alt_root.sh b/policycoreutils/tests/test_setfiles_alt_root.sh
index fd94040d0d58..b4992ed64f12 100755
--- a/policycoreutils/tests/test_setfiles_alt_root.sh
+++ b/policycoreutils/tests/test_setfiles_alt_root.sh
@@ -119,10 +119,67 @@ excludes_etc() {
 ln -s "$OUTDIR/link/rootfs/etc" "$OUTDIR/etc-link"
 for exclude in "$OUTDIR/real/rootfs/etc" "$OUTDIR/link/rootfs/etc" \
     "$OUTDIR/link//rootfs/./etc/" "$OUTDIR/link/rootfs/etc/." \
-    "$OUTDIR/etc-link"; do
+    "$OUTDIR/etc-link" "$OUTDIR/etc-link/../etc"; do
     excludes_etc "$exclude" "$OUTDIR/link/rootfs" \
         -r "$OUTDIR/link/rootfs" "$OUTDIR/file_contexts"
     excludes_etc "$exclude" "$OUTDIR/link/rootfs" "$OUTDIR/file_contexts.probe"
 done
 
+# A symbolic link that another user can replace is not followed, as in
+# fixfiles: one of the caller in a directory that others can write to, unless
+# that has the sticky bit.
+mkdir "$OUTDIR/real/open" "$OUTDIR/real/sticky"
+chmod 777 "$OUTDIR/real/open"
+chmod 1777 "$OUTDIR/real/sticky"
+ln -s "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/open/link"
+ln -s "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/sticky/link"
+ln -s open/link "$OUTDIR/real/to-open"
+excludes_etc "$OUTDIR/real/sticky/link" "$OUTDIR/link/rootfs" \
+    "$OUTDIR/file_contexts.probe"
+for exclude in "$OUTDIR/real/open/link" "$OUTDIR/link/open/link/" \
+    "$OUTDIR/real/to-open"; do
+    LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v \
+        -e "$exclude" "$OUTDIR/file_contexts.probe" "$OUTDIR/link/rootfs" \
+        > "$OUTDIR/output" 2>&1 &&
+        grep -q "^Would relabel $OUTDIR/real/rootfs/etc from " \
+            "$OUTDIR/output" &&
+        grep -q "$OUTDIR/real/open/link is a symbolic link that another user owns or can replace" \
+            "$OUTDIR/output" || {
+        cat "$OUTDIR/output"
+        echo "FAIL: setfiles -e $exclude: followed a link that others can replace" >&2
+        exit 1
+    }
+    count=$((count + 1))
+done
+
+# Neither is a symbolic link that belongs to another user: whoever owns
+# a directory on the way to an excluded one must not be able to have another
+# directory left out. This takes a second user: root has one, and so has a
+# user namespace with the subordinate user IDs of the caller. Either has to
+# be able to give the link away: a user namespace may come without the
+# capability for that.
+two_users=
+[ "$(id -u)" = 0 ] || two_users="unshare --map-root-user --map-auto"
+ln -s "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/planted"
+ln -s planted "$OUTDIR/real/to-planted"
+if ! $two_users chown -h 1:1 "$OUTDIR/real/planted" 2> /dev/null; then
+    echo "SKIP: the link of another user: neither root nor a user namespace can change the owner of a link"
+else
+    for exclude in "$OUTDIR/real/planted" "$OUTDIR/link/planted/" \
+        "$OUTDIR/real/to-planted"; do
+        $two_users env LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" \
+            -n -F -v -e "$exclude" "$OUTDIR/file_contexts.probe" \
+            "$OUTDIR/link/rootfs" > "$OUTDIR/output" 2>&1 &&
+            grep -q "^Would relabel $OUTDIR/real/rootfs/etc from " \
+                "$OUTDIR/output" &&
+            grep -q "$OUTDIR/real/planted is a symbolic link that another user owns or can replace" \
+                "$OUTDIR/output" || {
+            cat "$OUTDIR/output"
+            echo "FAIL: setfiles -e $exclude: followed the link of another user" >&2
+            exit 1
+        }
+        count=$((count + 1))
+    done
+fi
+
 printf '%s\n' "setfiles alt root: $count cases passed"
-- 
2.56.1

