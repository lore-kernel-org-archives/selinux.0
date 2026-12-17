Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522146;
	b=gfxZS3fEELvGKkKYXpfv1wKrkbA5zFDZDQLODbmTFeQfSU3garTVNfSIeTCkJVQXGo68
	 AGSMl7SqZ1/wAQnTVYuYB3KHFmvV/iARSNmhuwAH23NlVIz0rMAgOj28qqL0iTU0ePm8r
	 /bY4fqnMVbHVHAbp9RWFs3SkyZIC/AKKoLuBai08e11ILzekhoerrMkXSU9K88CF97E08
	 U+3x3W16rP6x0oWmcgXm0Kq0UbicogglF+vhiIMeD0CcOLIjgfzHO203KdIB8rysLSp5E
	 LFRcACW116c76B1iguxxSIVflOyirII2DnVvVQei/vzUswJyGcRgoV/+SiaaoAI7H7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
	b=QtkpDhnhm14OC8chR0H03/KSzqKFzJpmZ/ZLKAc66qze27vcXgEd84HQCLC5RScMUDcq
	 u94W4k8btOfVEeOGxGX+Qx6B/57YfAPLYvhX6qwC4/hi9/riNbu9RYFdt8IxmUdLMEJkG
	 jkHl9zpekRLoIjoeN6NZ+WaHKpBZCldCdXkcDneZV9M7UCwu5SOqunfvzkl0V5a+okkCn
	 8rZirQvz3IvWjxlS4XPhoT2lztYRznnilnre86NQdLlWdELR46LOZin4J3o6oUeZztF3X
	 8uNt7jJDvjvyXHhjOFYq2c5yhGZgdtQKqGyfSKDHL6tGroMHqIXs2Sal+mm2Vi8DEsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3cst52y;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE20606A688
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE20606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M3cst52y
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-53644ab1f7bso8046211cf.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522145; x=1798126945; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
        b=M3cst52ymOv0MaKQqlkGSTDBjOX1g6Vb79ZdRqUSgy93xBMX5ZX4TC6/Y0cu0Op8R8
         DJM4hAd4OAovlMB8dLGsKa3+8jfkPbcOfprXBtq/8XqLiXCCbLlPRkzKiabQ+l/2dz4H
         ML5BhHnrwnAkpbdQnfmx7sZvN3h4ZIJaFwBWzdZEEaMdI5FUQWhkEw/TqDhVkWzngJEY
         z2PNtYLqnMQ/NVSjTJlCTGDAVUfFip4a4V1ss6d7METyKIHekoevRG5pRBedIn6ahI83
         bq7tNwgi6pCnzAj1csocNs7oHm2rEHoDy/wBeN7yoQT80aQkdJvZZAXbT24qBtanTK7X
         rpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522145; x=1798126945;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jxE9vR0hj1G2EGeO5YIreFNIFXSb6PmQFQPZuO99ZNc=;
        b=W6L/4SqJvkI7HcQFlaa4zL/jBXlQ3eYitrDU6BgCPfvvJVkz8t9WFWs3cXhELDQzak
         eBdlWAhwRFRGsRkctc66Y4++ZDFAO8WJ67YWfVpqn++eI2ozLGHAafXiCO7bhshHlh3r
         YZSyXGPmPPSR/fFeDaq2y5PFVfIhw/OExLHI0nZIikhOZEIqh0R1W9TFleJSjMo2NrOn
         I4giQw9G0NXWFMjcApPUwLor0tzOMwooNWt8EOHDsheifPAuBipJ6yFbRAlAlxj/TJ2k
         z8+F8CQ+AaHTyu1H0CSKlsL76zo4EXY1zQCdAjOjiFys2cqgDVo/iE2QL5zwDdKgzo3c
         kwSw==
X-Gm-Message-State: AB4q+uHlRNQ8lxNt8RXuwN6ZPHh7pPkjNhppKz+6x8ELlauuMfRS/45a
	0F2hqKrHrNTZFAeFUmD6cVF75NrCGS9crw9mt0DqIrFcjjClBgxk/u2UuXMtKVJR
X-Gm-Gg: AZFdTZcHfJ8+8FoBVsJ41IyUn1F5r5UnFJ3eaxEfqWJU5zhVwZBQqxG9+W3A3JlI2le
	rklMKimX8dJl6ZXkXuNAE7wtKNo8zbich2N7UTWwVW2cn9cjZk2BLtcR85UCHCfO5TNMgAdQGNy
	bPlescVpyb/mGklvVur+bGZgWwhIqmrNVYKi99rfQdj9bpH0I3HN69fJuyzaGq1aWYdpWyCwv7V
	P9Igy+1BDIb26PlCu70CgHHyBq9ScaabqvCMiuT7P36yFEDomaknrXoQ7hHF0euX/0PX0iyY6tK
	07aHVV3LO9CRp8Gt8Qpl3e/ILKFTrZDiFQ1lSHkVwFVnQQj3trpAPwCFlFJ6ThDNzobJlM0ukKE
	nKJ4kJhSP5AmqmSUkUqeoCP1orXvKFOOR3rJ5FKOntF3lEb4aLSv054VYInYC3NuvFaaeV3E0Ih
	Z24cyJqfw/1VaJd/OmGzAoCtaW5RUSUkhOBrx+pUyJckNdcLojpQNdWz9NyQts0iXQt0WOkfffY
	eVvdwDSQ7fY733rj7427OIh4D090XUlROcC4V3IK1jM0Nt2dXFew08Fsx84RlsUkCIgJ9qnFXGc
	IY/ZBnlBPyQAXqukPFwxji1okdG+roC7Uy6rZY3Gg5IE40GcuCA3VTeLHcIi/UzkRnPpRkDqsTn
	sQ/zNaFL4UeUZ3ARPsXfpCk3QNqeBI/boMYje6KUTBnX2WDdTRxqkhA26suNRmoWUvdSFwycuvf
	Wf7oC67mmUy4daHe5aKgm2UHgDPxxG3HRBKbDHcrVdRAovs2EgMQjrA6IPLH2jqgREkbOKOQ==
X-Received: by 2002:a05:622a:1791:b0:55e:b02a:12ae with SMTP id d75a77b69052e-56050aa3994mr32883361cf.35.1797522144583;
        Thu, 17 Dec 2026 07:42:24 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:24 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 03/12] policycoreutils/setfiles: canonicalize the -r and -e directories
Date: Thu, 17 Dec 2026 10:41:58 -0500
Message-ID: <20261217154207.1621860-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
References: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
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

