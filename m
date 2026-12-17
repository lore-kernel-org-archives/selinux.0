Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531650;
	b=D+bP362ldthxbhMP6cS8lG5GWynqsRZwVf9scwkdsh6G4z/QFKVbCy/EweFlc5otTCA1
	 ZHWqS+xOsd8oz7mcQGHuPf85qHTysoz/RAZnP/R1Ll+4iY2wsY30b65Y676gkKLhc3t0H
	 /eGqRbvvVy3BvBzdAPGwYXp5gIs/0/fBZRNn/nKzBa6Anya1D9IIHsUqAa5TN/VvGWePf
	 qWGSjifbx0W2R1bfcTG070Wwb3qoMKavCaROzwKHIqJMnKUq/8waXVrs4zDIBXJgcV2Tf
	 1ZpQ3uF4otxiptRaivvsKEWRZblFD8H8AyhKGqwFLie25OnA1e7vS1SlNfP6crZtuOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
	b=lJlRYjWz8GjohSaUbrlk8Cxp3HkVWLsVv4za14HamGrl90QuoDDMMTkSEMVg3KIjAhRf
	 sgCUKz/6h0Gekiy7OeJzuWL8yK8iyqaPjydEQG7mfvn3uiGI4gAeaPoXBsDFgxtgVQdQz
	 XpzYfcuAOkFd+apBTzaNWNzQK2WT0Z/+6vwl/DN1KRNsusu9HQ5eyy2Y4oeoZdxkFxriU
	 aP65eZnZZZgeqv1w7V41Ssl/RaYcnJMyt9HNyEO44vZvtl3iFntlJRXXswf3UI+fRaJvw
	 KnkoA/Q+Jf/i1M/UyymjiJ+dLWaQe464PYdZF2V3WArmqYj/cl5BnzPcl0TNLTWO4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCjc1vJM;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2CA606A334
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C2CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CCjc1vJM
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56036ab118dso14081191cf.0
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531649; x=1798136449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
        b=CCjc1vJMTcYsKSY5cpnRiUbh79i7GLJ6hj5jb1h7dvQhhzBRE71qI1hPb3GQtACofe
         xUFVhuSqVHhkgUKuued+/EIv/wr6qvdMyORWCZK+79LPUygomJ8+i9XSw68gXmQxGWHF
         2jMK8X8uA3GnYcq8Wc2MOvYn4PdvN4OSQ/QKVkgoa/PGyDszBmFdCHKH6jrBIELIV47Q
         pt6hst2AUNyutRivYt16lvyJMR2w5KNDrhjxOBSlNiL4svuTWefaMQwd7cez03jFiV1Q
         eXEvDH/YMTd5csOFjmWxmupvBE/W4uRIIrpby3oxTenCzYtWzS9GtdmBNRSw5004ujJr
         KqTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531649; x=1798136449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
        b=ioJDuZt8C8aA4LHR1aJLL0EIyjUoCcVfSBM9fyZvgWKRua/czTLXNPN8T+ntTaDuKA
         qkzR8LIus46oetqoDtcXQbIevbp/hwH0jqYyWtciCuaQaMNIT3TztoTJBQVuv9yUYzhN
         fLFM81y1KepIsEaPklM7yx3OLPotKabq/jZgy46K9e/y6HeMfb/E1XoUzuZq8kM/tux8
         KOFdqAqJ1omSx0PBo6rR9TsJlosbn7jCRIAzE+u1YjIhgu4yAwZ8UgeOFoW/IZLhvEy6
         GqW3neqd28Jujw8l42QhDKY6T6KAINmUuFqLUzfA1kiIg/BwuHIB7oxuicDlbvvIan1y
         uqiA==
X-Gm-Message-State: AB4q+uE7i2Bevji0MaSLSGTA1dwcG8P3VWPu3Yt1sTs9w3QatHBQiagR
	FGNHCPd+YHWxOM4iWfP2jk1zZLTgrUGLEPJwS+gVclCfXL0K7gItAZ7QxVLxsRsc
X-Gm-Gg: AZFdTZe7sVqWv/chM6iBvrd1UNx2SVxLlSdzTXhdGEjobNznguykyw4qCQMS93UVecN
	3XD3r6/slRAJ8+WH3cn9C1rj6Y043hqSVd+E4xG6uaZmxVDv93SsSVaTYJDAFdvpkWrqJduiqMZ
	89qKB+EGZpj+EYx/3l+hvu8WfJOsKk8wPzSy+t1cc7PfnyCYwrCIjlgZd86OV+7ZSTPS2l8iNuH
	2Nm2FdE5WxE+2FHqjZVK0QnblzZvgcj9RQeBECE3UzcQ3lWJVplnPekmoeUsa71t2vTtHhdwEom
	ITSOUdtnY/mMqKn7w52L7JA+weLn5QyCENxpvJa7dYyOlm0c8LUKFLzFcswnwpLj5w6z2vJ+s7f
	c2d0/8erFI7+4cqh3jlPHx7ujNFaiu3IVaKbJaiSlJEl0m4XFR8S10kKtw4r9ywLQIJx+Hn36F+
	ZaRCk7ZTqzk5HoANi5+2jOo/PeQVLCAxwaJxoAgnn/Bog0zzMz3tGUoGfwbLxpuuWD3z2OsUxdl
	BQ0ixJAbejffbeKTvy6GOxqDrG9wtQBr8RMofHJn7HGeaWc/3fOlhgChU/KXhNZohfS3RknoBTG
	KNpV+FIZB4/PBvtpHzbOuEldD7V42ADmgbOL4l9ueqSPzBZT78kBnOpW4lK/Xb8U++7hzGFekfW
	UUj7HiX2xPzGBP9nZFJv7QEp/iLoqXjENATBrXfFgdDapu1fl0AtF80evfzXpqcNg25WAlX30ep
	s37M5znkGNBBnRZGFyWKQlXsr5EtItXmq1bQksgT4TKpgtmFQTBjSuYmBQHJyxsZWKLS8A
X-Received: by 2002:a05:622a:13cb:b0:560:1f3b:7374 with SMTP id d75a77b69052e-560508e1b1fmr41402691cf.9.1797531648928;
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 03/13] policycoreutils/setfiles: canonicalize the -r and -e directories
Date: Thu, 17 Dec 2026 13:20:20 -0500
Message-ID: <20261217182031.1937041-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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

Since setfiles started setting SELINUX_RESTORECON_REALPATH,
libselinux canonicalizes every pathname to label before comparing it
to the alternate root with strncmp(). set_rootpath() still stored the
-r argument as typed. So a relative root, a root containing "//" or
"/./", or one reached through a symbolic link matched nothing:
"setfiles -r rootfs file_contexts rootfs" reported "is not located in
alt_rootpath" for every file and exited 255. This is a regression in
3.12-rc1.

Canonicalize the root with realpath(3) in set_rootpath(). setfiles
turns on REALPATH, so it is the right place to do this. libselinux is
left alone, because other users of
selinux_restorecon_set_alt_rootpath(3) may pair a non-canonical root
with non-canonical pathnames and no REALPATH.

Reject "/" after canonicalizing the root rather than before. Otherwise
"//", "/." or a symbolic link to "/" passes the check, and libselinux
strips the resulting "/" to an empty root, which is the same as not
using -r at all.

The directories given with -e are compared with the same pathnames, and
have the same problem, with and without -r: an exclude that is reached
through a symbolic link, or that contains "//" or "/./", is ignored
without a message, and the directory is relabeled. With -r this was hidden
by the error above. Exclude the directory that realpath(3) finds as well as
the name as typed, which still matters for other files that are given to
restorecon without -R. This applies to restorecon in general, which has
always canonicalized the pathnames. Say so in setfiles(8) and
restorecon(8).

Behaviour changes: a root that cannot be resolved (a dangling symlink,
EACCES) is now a fatal error instead of a per-file one. And
"setfiles -r LINK spec LINK", with LINK a symlink to the root, now
reports a mismatch where it used to label the symlink itself as "/";
"setfiles -r LINK spec LINK/etc" now works.
"-e LINK", with LINK a symlink to a directory, now excludes that directory
as well. "fixfiles -C" excludes /home and others in this way, so it now skips
e.g. /var/home where /home is a link to it.

Add policycoreutils/tests/test_setfiles_alt_root.sh, run from the
previously empty policycoreutils "test" target. It uses setfiles -n,
so it needs neither root nor SELinux, and it fails without this fix.
It also checks that a sibling whose name starts with that of the root is
rejected, which needs the previous patch, and the excluded directories.
It is only skipped where the host is verified to keep setfiles from
reporting labels: the policy does not know the context, no policy is
loaded, so that the kernel replaces it by its own, or the file system has
no labels. A setfiles that cannot be run fails the test.

Reference: ANT-2026-93XS0ZCB
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   2 +
 policycoreutils/setfiles/restorecon.8         |   1 +
 policycoreutils/setfiles/setfiles.8           |   1 +
 policycoreutils/setfiles/setfiles.c           |  41 +++++-
 policycoreutils/tests/setfiles_probe.sh       |  78 +++++++++++
 .../tests/test_setfiles_alt_root.sh           | 128 ++++++++++++++++++
 6 files changed, 244 insertions(+), 7 deletions(-)
 create mode 100644 policycoreutils/tests/setfiles_probe.sh
 create mode 100755 policycoreutils/tests/test_setfiles_alt_root.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 897065a4f680..132c1d3051c8 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -13,4 +13,6 @@ all install relabel clean:
 
 test:
 	bash ./tests/test_fixfiles_exclude.sh
+	(cd setfiles && $(MAKE) setfiles)
+	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index ca72d0a59b8f..2dbbc6f3b6e9 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -84,6 +84,7 @@ but operates in a slightly different manner depending on its argv[0].
 .TP
 .BI \-e \ directory
 exclude a directory (repeat the option to exclude more than one directory, Requires full path).
+If the name leads through symbolic links, the directory that it leads to is excluded.
 .TP
 .BI \-f \ infilename
 .I infilename
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 26f8760132e5..09e3f5a5a740 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -78,6 +78,7 @@ show what specification matched each file.
 .TP
 .BI \-e \ directory
 directory to exclude (repeat option for more than one directory).
+If the name leads through symbolic links, the directory that it leads to is excluded.
 .TP
 .BI \-E
 treat conflicting specifications as errors, such as where two hardlinks for
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index 194dabb842ac..22edbd64b162 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -49,19 +49,46 @@ static __attribute__((__noreturn__)) void usage(const char *const name)
 
 static void set_rootpath(const char *arg)
 {
-	if (strlen(arg) == 1 && strncmp(arg, "/", 1) == 0) {
+	/*
+	 * SELINUX_RESTORECON_REALPATH canonicalizes the pathnames to label,
+	 * and they are matched against the alternate root as strings, so
+	 * the alternate root has to be canonical as well.
+	 */
+	r_opts.rootpath = realpath(arg, NULL);
+	if (!r_opts.rootpath) {
+		fprintf(stderr, "%s:  cannot resolve alt_rootpath %s: %s\n",
+			r_opts.progname, arg, strerror(errno));
+		exit(-1);
+	}
+
+	/* Check the canonical name, to catch every spelling of "/". */
+	if (strcmp(r_opts.rootpath, "/") == 0) {
 		fprintf(stderr, "%s:  invalid alt_rootpath: %s\n",
 			r_opts.progname, arg);
 		exit(-1);
 	}
+}
 
-	r_opts.rootpath = strdup(arg);
-	if (!r_opts.rootpath) {
-		fprintf(stderr,
-			"%s:  insufficient memory for r_opts.rootpath\n",
-			r_opts.progname);
+/*
+ * Exclude a directory. The excluded directories are matched as strings against
+ * the pathnames to label, which SELINUX_RESTORECON_REALPATH canonicalizes, so
+ * exclude the canonical name as well.
+ */
+static void exclude_directory(const char *arg)
+{
+	char *resolved;
+
+	add_exclude(arg);
+
+	resolved = realpath(arg, NULL);
+	if (!resolved && errno == ENOMEM) {
+		fprintf(stderr, "%s:  out of memory while excluding %s\n",
+			r_opts.progname, arg);
 		exit(-1);
 	}
+	if (resolved && strcmp(resolved, arg) != 0)
+		add_exclude(resolved);
+	free(resolved);
 }
 
 /*
@@ -302,7 +329,7 @@ int main(int argc, char **argv)
 					optarg, strerror(errno));
 				break;
 			}
-			add_exclude(optarg);
+			exclude_directory(optarg);
 			break;
 		case 'f':
 			use_input_file = 1;
diff --git a/policycoreutils/tests/setfiles_probe.sh b/policycoreutils/tests/setfiles_probe.sh
new file mode 100644
index 000000000000..c2c78098645e
--- /dev/null
+++ b/policycoreutils/tests/setfiles_probe.sh
@@ -0,0 +1,78 @@
+# Sourced by the tests that look at what "setfiles -n -F -v" reports.
+
+#
+# canonical_context CONTEXT: print CONTEXT as the kernel returns it.
+#
+canonical_context() {
+    {
+        printf '%s' "$1" >&3 && tr -d '\0' <&3
+    } 2> /dev/null 3<> /sys/fs/selinux/context
+}
+
+#
+# host_limitation CONTEXT DIR: after setfiles has exited with $rc and the
+# messages $output, print why the host keeps it from reporting that DIR would
+# get CONTEXT.  Fail if there is no such reason, or if it cannot be verified
+# without setfiles: then setfiles itself is at fault.
+#
+host_limitation() {
+    if [ "$rc" -eq 0 ]; then
+        # Without a policy, the kernel takes any context for that of itself.
+        if [ -w /sys/fs/selinux/context ] &&
+            canonical=$(canonical_context "$1") &&
+            [ -n "$canonical" ] && [ "$canonical" != "$1" ]; then
+            echo "the kernel replaces the context $1 by $canonical"
+            return 0
+        fi
+        # With SELinux enabled, file systems without labels are left out.
+        [ -z "$output" ] && [ -e /sys/fs/selinux/enforce ] &&
+            options=$(findmnt -n -o OPTIONS -T "$2") &&
+            [ -n "$options" ] || return 1
+        case ",$options," in
+            *,seclabel,*) return 1 ;;
+        esac
+        echo "the file system of $2 has no labels"
+        return 0
+    fi
+    case $output in
+        *"has invalid context $1"*)
+            # With SELinux enabled, the policy has to know the context.
+            [ -w /sys/fs/selinux/context ] &&
+                ! printf '%s' "$1" 2> /dev/null > /sys/fs/selinux/context ||
+                return 1
+            echo "the policy of this host has no context $1"
+            ;;
+        *"Could not set context for $2:  Operation not supported"*)
+            LC_ALL=C getfattr -h -n security.selinux "$2" 2>&1 |
+                grep -q 'Operation not supported' || return 1
+            echo "the file system of $2 does not support labels"
+            ;;
+        *) return 1 ;;
+    esac
+}
+
+#
+# probe_setfiles CONTEXT DIR COMMAND...: run setfiles and check that it
+# reports that DIR would get CONTEXT.  Skip the test if it does not because of
+# a limitation of the host, and fail it for any other reason, for example if
+# setfiles cannot be run.
+#
+probe_setfiles() {
+    context=$1
+    dir=$2
+    shift 2
+    rc=0
+    output=$(LC_ALL=C "$@" 2>&1) || rc=$?
+    if [ "$rc" -eq 0 ]; then
+        case $output in
+            *"Would relabel $dir from "*" to $context"*) return 0 ;;
+        esac
+    fi
+    printf '%s\n' "$output"
+    if reason=$(host_limitation "$context" "$dir"); then
+        echo "SKIP: $reason"
+        exit 0
+    fi
+    echo "FAIL: $* exits with $rc and does not report $dir" >&2
+    exit 1
+}
diff --git a/policycoreutils/tests/test_setfiles_alt_root.sh b/policycoreutils/tests/test_setfiles_alt_root.sh
new file mode 100755
index 000000000000..fd94040d0d58
--- /dev/null
+++ b/policycoreutils/tests/test_setfiles_alt_root.sh
@@ -0,0 +1,128 @@
+#!/bin/sh
+#
+# setfiles -r must accept every spelling of the alternate root: the pathnames
+# to label are canonicalized with realpath(3) before they are matched against
+# it, so a relative root, a root with redundant components or a root reached
+# through a symbolic link has to be canonicalized in the same way.
+#
+# Runs with -n (no labels are changed), so neither root nor SELinux is needed.
+# With SELinux enabled, setfiles reports nothing to relabel on a file system
+# without labels, and checks the contexts against the policy of the host. The
+# test is skipped where setfiles without -r is verified to be limited by that.
+#
+set -eu
+
+# The libselinux that setfiles is tested with may be built with sanitizers,
+# which the system utilities used below cannot load: keep it to setfiles.
+SETFILES_LIBRARY_PATH=${LD_LIBRARY_PATH:-}
+unset LD_LIBRARY_PATH
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+# shellcheck source=setfiles_probe.sh
+. "$BASEDIR/setfiles_probe.sh"
+SETFILES=${SETFILES:-"${BASEDIR}/../setfiles/setfiles"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/setfiles-alt-root.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+# The expected output names the files by their canonical pathnames.
+OUTDIR=$(CDPATH= cd -- "$OUTDIR" && pwd -P)
+
+mkdir -p "$OUTDIR/real/rootfs/etc" "$OUTDIR/real/other" \
+    "$OUTDIR/real/rootfs-peer"
+ln -s real "$OUTDIR/link"
+ln -s / "$OUTDIR/slash"
+cat > "$OUTDIR/file_contexts" <<'EOF'
+/		system_u:object_r:root_t:s0
+/etc(/.*)?	system_u:object_r:etc_t:s0
+EOF
+
+count=0
+
+run_setfiles() {
+    LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v -r "$1" \
+        "$OUTDIR/file_contexts" "$2" > "$OUTDIR/output" 2>&1
+}
+
+fail() {
+    cat "$OUTDIR/output"
+    echo "FAIL: setfiles -r $1 file_contexts $2: $3" >&2
+    exit 1
+}
+
+# labels_etc ALT_ROOTPATH PATHNAME: rootfs/etc has to be labeled as /etc
+labels_etc() {
+    run_setfiles "$1" "$2" || fail "$1" "$2" "failed"
+    grep -q "^Would relabel $OUTDIR/real/rootfs/etc from .* to system_u:object_r:etc_t:s0\$" \
+        "$OUTDIR/output" || fail "$1" "$2" "rootfs/etc is not labeled as /etc"
+    count=$((count + 1))
+}
+
+# The same label without -r, to see whether the host lets setfiles report it.
+printf '%s(/.*)?\tsystem_u:object_r:etc_t:s0\n' "$OUTDIR/real/rootfs" \
+    > "$OUTDIR/file_contexts.probe"
+probe_setfiles system_u:object_r:etc_t:s0 "$OUTDIR/real/rootfs/etc" \
+    env LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v \
+    "$OUTDIR/file_contexts.probe" "$OUTDIR/real/rootfs"
+
+# Relative pathnames are relative to the parent directory of the root.
+cd "$OUTDIR/real"
+
+labels_etc "$OUTDIR/real/rootfs" "$OUTDIR/real/rootfs"
+labels_etc rootfs rootfs
+labels_etc ./rootfs/ rootfs
+labels_etc ../real/rootfs "$OUTDIR/real/rootfs"
+labels_etc "$OUTDIR/real//rootfs/." "$OUTDIR/real/rootfs"
+labels_etc "$OUTDIR/link/rootfs" "$OUTDIR/link/rootfs"
+labels_etc "$OUTDIR/link/rootfs" rootfs/etc
+
+# A pathname outside of the alternate root still has to be rejected, also if
+# its name starts with that of the root.
+for root in rootfs "$OUTDIR/real/rootfs"; do
+    for path in other rootfs-peer; do
+        if run_setfiles "$root" "$path"; then
+            fail "$root" "$path" "succeeded"
+        fi
+        grep -q "$OUTDIR/real/$path is not located in alt_rootpath" \
+            "$OUTDIR/output" ||
+            fail "$root" "$path" "failed for another reason"
+        count=$((count + 1))
+    done
+done
+
+# "/" is not an alternate root, however it is spelled.
+for root in / // /. /../ "$OUTDIR/slash"; do
+    if run_setfiles "$root" rootfs; then
+        fail "$root" rootfs "succeeded"
+    fi
+    grep -qF "invalid alt_rootpath: $root" "$OUTDIR/output" ||
+        fail "$root" rootfs "failed for another reason"
+    count=$((count + 1))
+done
+
+# excludes_etc EXCLUDE PATHNAME [OPTION...]: rootfs/etc is not labeled, but
+# rootfs is, if EXCLUDE names the former, in whatever way.
+excludes_etc() {
+    exclude=$1
+    path=$2
+    shift 2
+    LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" "$SETFILES" -n -F -v \
+        -e "$exclude" "$@" "$path" > "$OUTDIR/output" 2>&1 &&
+        grep -q "^Would relabel $OUTDIR/real/rootfs from " "$OUTDIR/output" &&
+        ! grep -q "^Would relabel $OUTDIR/real/rootfs/etc" "$OUTDIR/output" || {
+        cat "$OUTDIR/output"
+        echo "FAIL: setfiles -e $exclude $* $path" >&2
+        exit 1
+    }
+    count=$((count + 1))
+}
+
+# The excluded directories are matched against the same canonical pathnames.
+ln -s "$OUTDIR/link/rootfs/etc" "$OUTDIR/etc-link"
+for exclude in "$OUTDIR/real/rootfs/etc" "$OUTDIR/link/rootfs/etc" \
+    "$OUTDIR/link//rootfs/./etc/" "$OUTDIR/link/rootfs/etc/." \
+    "$OUTDIR/etc-link"; do
+    excludes_etc "$exclude" "$OUTDIR/link/rootfs" \
+        -r "$OUTDIR/link/rootfs" "$OUTDIR/file_contexts"
+    excludes_etc "$exclude" "$OUTDIR/link/rootfs" "$OUTDIR/file_contexts.probe"
+done
+
+printf '%s\n' "setfiles alt root: $count cases passed"
-- 
2.56.1

