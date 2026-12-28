Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492056;
	b=IShaRj72fl5MnWcuxtfESv8d57WObQLHREBvpurt2PGbW+EFoxQcEcgLGKyiAr3+tBez
	 mGbizkgufpxtwBQ9cVEmeKOEdTOgjNhs1omwSZBFWWYLj98/qNSSTmrc3q4QLn7bFs+H7
	 DDDSa7UzzZz8ANr537u6EgY2BogZjT6tZ+krunbUiiUvuxGU3GcpWqw66o6rZRxj04QWI
	 x+K/kY4pJTBls6eCI70KJevIOk6x04KCp1wEHJ1icBPhpY59VJvnWzP7LCXfe6DRIQe19
	 z9WLVGb9MRQGStgqhS5GzWR3oilwvdpKoNlXK69m+eDFRgH0Q2tCATQVyNXMRCkVl+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXR9C7AQeT3rWt12W8cUzyLAgrOtKzs6nIMNereZmk8=;
	b=tECZFJsn+1yL7iDy2oWGZuJnGOe9Dv+Er/VcErSwOF6WTt8crhAXHkD2LgBXEWoUac6e
	 VZ1fKyaIaDYlRROTyCuxLqLNFuHXIrSakHVyawZMgEXQqajHlSP6CpnJnECVAZQokBa52
	 DXxrL+PQEJj8DzRmmp5q2V7CFG7ktIdMiSEhrnnu8fhnW5TbeFmmovSRG+LZQoA/85ut1
	 kodaErbJ39GLD/n1Dgo70rZrkFeT93ikVz57K7E6YNeN3GAkXB49hp7XzKyporA0d3Vhx
	 dgNARL7Ad5yFcodHjVp4xSGjMpSSnX1qLWDvyZxa4b3exMAoRPdYHpz/CH02+ZmSD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUi77irX;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3CE606A68C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3CE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IUi77irX
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-95302c86c24so715195085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492055; x=1799096855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lXR9C7AQeT3rWt12W8cUzyLAgrOtKzs6nIMNereZmk8=;
        b=IUi77irXXleXh8AgZQYuresomhXSX7PIdcT7IVs8hExMyOEq5sUQHUnlQzv6/ro8iD
         7j1n9vtlv8klpoKbp1V4oBW2S8CyhK1AfCxT4K6Iw5hBabhZ0PchItQJ5QkcYY6aN+m3
         Azl1hZoWR73V5RuLK57Y03EkPBYthDNuIxfLnafYFjMqpLOIgHmt13C5CgFS6saeYySd
         9FeHiShbA/jLXs5K7ochRtVElILgv+nTBaKT+fQzy/VYCPAd1w3hvEF2McZIF8krUs41
         GV05uJHlFTVFPMO1HTqEPTvQEgQsom0tV9c0z15Os0QJO8cX+q/cw9J1lZ8Loawbr2Ne
         maRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492055; x=1799096855;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lXR9C7AQeT3rWt12W8cUzyLAgrOtKzs6nIMNereZmk8=;
        b=w6sBmsoCNnnj/tvV4Ls9YnYgH8EqGolelJvFMzs9rLCI/oLhQk6EtVnHGR7ulPzHEN
         vGeJjY4L8yhLkaEDMYAHUszcPkANT3ZKhm3SHZsmnhm7QjDc7VEjh4I1Rs/qhHePHF/9
         u5yZSlToP6TwcZ3LvkoNuRP6QMTi1EKjNAwartFTLj1i422+7x0tK3yK67MUEE5WZHq5
         oKtWWSYnjXFTBnjmz+H74Qz54pU4bUZ7khPTZbqDoyRaluRUYrVzTy8ZBKVewsSLXe4I
         /dVfPJvW+qcQYsMXrIN2+SCiHR9pDSFQ0I5AS8Mfk19DG44SlDMJ4QSlIc/Aj2Qvh7Ow
         Ddjw==
X-Gm-Message-State: AB4q+uGEy5nRdg4SJSGZuaLJJJnfWXqdSYOLh6nHLDH0JmTcoUh7EkIR
	jPMPloVLFZIHrkpGMyCKcpKn1Y1DwzCsUTmBH3K3VrkwpMwZefW8lqvYb4w9Dzut
X-Gm-Gg: AZFdTZe2ea/X+cXrfeQ4xV8dviV0e1eEh+slMLKcGvMcKYgpvpvpMrW/09k2om9qi+K
	sBmp3RYmztiMeLBt2W/lcamzdLMNw1snvFXd36PpOFO1hEpe/LOFD7RBsQjjKUAzIoLMqwA819G
	RNsO0KfmcE3Ae0vrhYEBWwWb4t/Q2Gbwj6T/P1zOV/jTnABJ5TsXhQ6HdpSm+8VNQv8ci1oBaxA
	I6Gcxc8KUqHOBRPV1eU4U5XjiQVBr7mNcOETXcimYBew2+dEXmsdSMtgLJhBgY4kM9FvGheYBCT
	ZUgfvMrScGdCZ4fPr/ML/tuG7FpKtVdtLwLamvtMb8bP//6iF7ZtHFXQYmLJCRG7qKFZq0kNdxA
	AEhXrwUsRiABtoNrgYoMpSb+m/EuMZhE81A0ofs8HBt82G8Af5HtUco2Ujv0WRK2kOZtX3ckXlu
	pAxIGgRoo/uee6YYfTWWt0jbQLSrJIWCEYgNGp75pqwV6qQmUMGbRGmUFzL8dnfDO0Mmn2fI/XD
	exAv+fnmT14Y6ynjT8QiMTZJUYe3dsj0gtlRw4zQGbhDTf+lzozrTZD9o2HV8rPoSPTaj805eEN
	V247yideov2w758hDuqh7LMxCryXXGnclNIUESZPzkEeDhYHl7Ee6lNPO7Cq9o10Ymi67u3hwYm
	4Wke5S3fEoAU0etJGHY4mkw7hesiYlgjyXkGQt4B3N0ydzy8ROvGTCdYfXHF9ap/feE74sxjYg8
	+ir8KJBvn7LokyRJcAF3EWFTOZG8Y6EUjjzqRcjVNMbi5blrl6aMKgDNLUxT2YzIUEMmOb
X-Received: by 2002:a05:620a:a016:b0:955:5da4:5ece with SMTP id af79cd13be357-9562c002b2emr2947219485a.27.1798492054661;
        Mon, 28 Dec 2026 13:07:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 042/423] fixfiles: use the file contexts of both roots for a full relabel
Date: Mon, 28 Dec 2026 15:59:53 -0500
Message-ID: <20261228210648.3758819-42-stephen.smalley.work@gmail.com>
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

libselinux looks up file_contexts and each of the files that go with
it, .homedirs, .local, .subs and .subs_dist, in /etc/selinux and then
in /usr/lib/selinux: a policy package can ship its files in the second
directory while the local ones are in the first.  It does so only when
it is not given the path of file_contexts.  With a path, the other
files are taken from the directory of that one alone.

restorecon gives no path.  fixfiles restore, relabel, check and verify
without a path run setfiles, with and without -M, and pass it the
file_contexts that fixfiles has found in one of the two directories.
The files of the other directory are then left out, and nothing says
so.  With

    /usr/lib/selinux/targeted/contexts/files/file_contexts
    /etc/selinux/targeted/contexts/files/file_contexts.local

"fixfiles check" reports that a file would get the context that
file_contexts has for it, where the default lookup, as restorecon does
it, returns the one of the local entry.  The same holds for a
file_contexts.subs_dist that stays in /usr/lib/selinux once
file_contexts is in /etc/selinux, and for each of the other files, in
either direction.

setfiles requires a spec file and has no way to ask for the default
file contexts.  Let an empty spec file stand for them, which was an
error ("No such file or directory") so far, and pass that from
fixfiles: libselinux then looks up each file as it does for restorecon.
Where all files are in one directory the result is the same as before,
and so is the digest of the spec files that -D and -I go by.

The tests that look at the arguments of setfiles expect the empty spec
file, and name the file_contexts of the test in its place where they go
on to run the real setfiles.  The new test runs fixfiles with the files
in different directories: with a stand-in for setfiles, and, where a
user and mount namespace can be had, with the setfiles of the build and
the scratch directories mounted as /etc/selinux and /usr/lib/selinux.

Not changed: where neither directory has a file_contexts, which
includes one with only file_contexts.bin, fixfiles still passes
/etc/security/selinux/file_contexts.  fixfiles -C still compares with
the one file_contexts that it has found.  setfiles with a spec file
that is not empty takes the other files from its directory, as before.

Reference: ANT-2026-KQ7188O4
Fixes: 27280a14f26e ("libselinux: search file_contexts files across configuration roots")
Fixes: 98aefb43b002 ("policycoreutils/scripts/fixfiles: search fallback configuration roots")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   1 +
 policycoreutils/scripts/fixfiles              |  11 +-
 policycoreutils/setfiles/setfiles.8           |  19 ++
 policycoreutils/setfiles/setfiles.c           |  12 +-
 .../tests/test_fixfiles_bind_mount_exclude.sh |   4 +-
 .../tests/test_fixfiles_exclude.sh            |  25 ++-
 .../tests/test_fixfiles_spec_file.sh          | 172 ++++++++++++++++++
 7 files changed, 225 insertions(+), 19 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_spec_file.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 93c5bcc44603..9bbe625a08d5 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -20,3 +20,4 @@ test:
 	(cd newrole && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
 	sh ./tests/test_fixfiles_onboot.sh
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_spec_file.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index edfb7bba7fab..6455feca5323 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -231,8 +231,13 @@ if [ -n "$SELINUXCONFIG" ]; then
     . "$SELINUXCONFIG"
 fi
 FC=$(selinux_resolve "${SELINUXTYPE}/contexts/files/file_contexts")
+# The spec file for setfiles.  For an empty one, setfiles looks up the default
+# file contexts as restorecon does: file_contexts and each of the files that
+# go with it may be in a different one of SELINUX_CONFDIRS.
+SPECFILE=""
 if [ -z "$FC" ]; then
     FC=/etc/security/selinux/file_contexts
+    SPECFILE=$FC
 fi
 
 #
@@ -398,7 +403,7 @@ fix_labels_on_mountpoint() {
 	done
 	shift
 	escape_pattern "$m"
-	${SETFILES} ${VERBOSE} "${excludes[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${ESCAPED_NAME}"
+	${SETFILES} ${VERBOSE} "${excludes[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q "${SPECFILE}" -r "${TMP_MOUNT}" "${TMP_MOUNT}${ESCAPED_NAME}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
@@ -456,7 +461,7 @@ case "$RESTORE_MODE" in
 	            escape_pattern "$m"
 	            mounts+=("$ESCAPED_NAME")
 	        done
-	        ${SETFILES} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} "$@" -q ${THREADS} ${FC} "${mounts[@]}"
+	        ${SETFILES} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} "$@" -q ${THREADS} "${SPECFILE}" "${mounts[@]}"
 	    else
 	        # we bind mount so we can fix the labels of files that have already been
 	        # mounted over
@@ -467,7 +472,7 @@ case "$RESTORE_MODE" in
 	                echo "${OPTION}ing ${m} (${fs_index}/${#FILESYSTEMS_TO_RELABEL[@]})"
 	            fi
 	            TMP_MOUNT="$(mktemp -p /run -d fixfiles.XXXXXXXXXX)"
-	            export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
+	            export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS SPECFILE TMP_MOUNT m
 	            if type unshare &> /dev/null; then
 	                unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash "${EXCLUDE_PATHS[@]}" -- "$@" || exit $?
 	            else
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index a86cc474deed..800e76dd9b00 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -265,6 +265,25 @@ specification other than
 .BR <<none>> \|.
 .RE
 .RE
+.IP
+The
+.IR .homedirs ,
+.IR .local ,
+.I .subs
+and
+.I .subs_dist
+files that go with
+.I spec_file
+are only read from its own directory.  If
+.I spec_file
+is an empty string, the default file contexts are used as by
+.BR restorecon (8):
+the file_contexts file of the policy and each of these files are looked up in
+.I /etc/selinux
+and then in
+.IR /usr/lib/selinux ,
+see
+.BR selabel_file (5).
 .TP 
 .IR pathname \ ...
 The pathname for the root directory of each file system to be relabeled
diff --git a/policycoreutils/setfiles/setfiles.c b/policycoreutils/setfiles/setfiles.c
index f7ee71225e93..c505d9372671 100644
--- a/policycoreutils/setfiles/setfiles.c
+++ b/policycoreutils/setfiles/setfiles.c
@@ -658,18 +658,20 @@ int main(int argc, char **argv)
 		cb.func_validate = canoncon;
 		selinux_set_callback(SELINUX_CB_VALIDATE, cb);
 
-		if (stat(argv[optind], &sb) < 0) {
-			perror(argv[optind]);
+		/* With an empty spec file, use the default file contexts. */
+		altpath = argv[optind][0] ? argv[optind] : NULL;
+
+		if (altpath && stat(altpath, &sb) < 0) {
+			perror(altpath);
 			exit(-1);
 		}
-		if (!S_ISREG(sb.st_mode)) {
+		if (altpath && !S_ISREG(sb.st_mode)) {
 			fprintf(stderr,
 				"%s:  spec file %s is not a regular file.\n",
-				argv[0], argv[optind]);
+				argv[0], altpath);
 			exit(-1);
 		}
 
-		altpath = argv[optind];
 		optind++;
 	} else if (argc < 2)
 		usage(argv[0]);
diff --git a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
index aacc6705a9a8..44888275027b 100755
--- a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -60,10 +60,10 @@ VERBOSE=-v
 FORCEFLAG=-F
 DIGESTFLAG=
 THREADS=
-FC="$tmp/file_contexts"
+SPECFILE="$tmp/file_contexts"
 TMP_MOUNT="$tmp/root"
 m="$tmp/fs"
-export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
+export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS SPECFILE TMP_MOUNT m
 
 out=$(unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash \
 	/ "$tmp/elsewhere" "$tmp/fs/excluded" "$tmp/fs/private[1]" \
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
index b936a0b5f791..968a1bba5db9 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -40,13 +40,20 @@ echo '/.* system_u:object_r:default_t:s0' > \
 echo '/old system_u:object_r:default_t:s0' > "$tmp/previous"
 
 # Record each argument in brackets, so that split names show.  Then run the
-# real program, if the test has put it into $tmp/real.
+# real program, if the test has put it into $tmp/real.  The empty spec file
+# that fixfiles passes stands for the default file contexts, which are those
+# of the scratch configuration here.
 for name in setfiles restorecon; do
 	cat > "$tmp/bin/$name" <<-EOF
 	#!/bin/bash
 	printf '[%s]' "\$@" >> "$tmp/args"
 	echo >> "$tmp/args"
-	[ ! -x "$tmp/real/$name" ] || exec "$tmp/real/$name" "\$@"
+	[ -x "$tmp/real/$name" ] || exit 0
+	for arg; do
+		shift
+		set -- "\$@" "\${arg:-$tmp/conf/targeted/contexts/files/file_contexts}"
+	done
+	exec "$tmp/real/$name" "\$@"
 	EOF
 done
 # A stat that names the file types as one with a translation does.
@@ -155,7 +162,7 @@ mkdir "$tmp/other"
 echo "$tmp/other" >> "$tmp/conf/fixfiles_exclude_dirs"
 run -M check
 args=$(sed "s|$tmp/run/fixfiles\.[^]/]*||g" <<< "$args")
-[[ $args == "[-v]$excludes[-n][-q]["*"/file_contexts][-r][][$tmp/fs]" ]] ||
+[[ $args == "[-v]$excludes[-n][-q][][-r][][$tmp/fs]" ]] ||
 	fail "fixfiles -M check: expected $excludes, got $args"
 count=$((count + 1))
 # The name of the mount point is escaped there as well.
@@ -169,7 +176,7 @@ run -M check
 set_mounts "$tmp/fs/private1" "$tmp/fs/slashes" "$tmp/fs/dots" \
 	"$tmp/fs/dots/sub/mount"
 run check
-[[ $args == *"file_contexts][$tmp/fs/dots][$tmp/fs/private1]" ]] ||
+[[ $args == *"[-q][][$tmp/fs/dots][$tmp/fs/private1]" ]] ||
 	fail "wrong mounts are relabeled: $args"
 
 # A mount point whose name looks like the escaped name of an excluded one, or
@@ -179,7 +186,7 @@ set_mounts "$tmp/fs/with space" "$tmp/fs/with space/below" \
 run check
 expected="[$tmp/fs/\\[x\\]\\*\\?\\{y,z}][$tmp/fs/a b"$'\t\n'"]"
 expected+="[$tmp/fs/with\\\\040space]"
-[[ $args == *"file_contexts]$expected" ]] ||
+[[ $args == *"[-q][]$expected" ]] ||
 	fail "mount points are not passed literally: expected $expected, got $args"
 # With -N there is one restorecon for each mount point that is not excluded.
 run -N 2000-01-01 check
@@ -194,7 +201,7 @@ cat > "$tmp/mounts" <<EOF
 /dev/vda $tmp/fs ext4 rw,seclabel 0 0
 EOF
 run check
-[[ $args == *"file_contexts][$tmp/fs]" ]] ||
+[[ $args == *"[-q][][$tmp/fs]" ]] ||
 	fail "wrong mounts are relabeled: $args"
 grep -q -x -F "$tmp/fs/ro only" <<< "$out" ||
 	fail "the read-only mount is not reported: $out"
@@ -204,7 +211,7 @@ for name in / // /. /./; do
 	echo "$name" > "$tmp/conf/fixfiles_exclude_dirs"
 	set_mounts / "$tmp/fs"
 	run check
-	[[ $args == *"[-e][/]"*"file_contexts][$tmp/fs]" ]] ||
+	[[ $args == *"[-e][/]"*"[-q][][$tmp/fs]" ]] ||
 		fail "wrong mounts are relabeled with $name excluded: $args"
 	run -M check
 	[[ $args != *"[-e]"* ]] ||
@@ -281,7 +288,7 @@ fi
 check_followed() {
 	echo "$tmp/fs/sticky/link" > "$tmp/conf/fixfiles_exclude_dirs"
 	run -F check
-	[[ $args == *"[-e][$tmp/fs/kept]"*"file_contexts][$tmp/fs]" ]] ||
+	[[ $args == *"[-e][$tmp/fs/kept]"*"[-q][][$tmp/fs]" ]] ||
 		fail "a link in a sticky directory is not followed: $args"
 	[[ $out != *"$warning"* ]] ||
 		fail "a link of the caller is reported: $out"
@@ -314,7 +321,7 @@ check_not_followed() {
 			fail "fixfiles $mode: $name is followed: $args"
 		# Its mount is relabeled: named to setfiles, or with a
 		# restorecon of its own for -N.
-		[[ $args == *"file_contexts][$tmp/fs][$tmp/fs/kept]" ]] ||
+		[[ $args == *"[-q][][$tmp/fs][$tmp/fs/kept]" ]] ||
 			[ "$mode $(wc -l < "$tmp/args")" = "-N 2000-01-01 check 2" ] ||
 			fail "fixfiles $mode: $tmp/fs/kept is left out: $args"
 		grep -q -F "fixfiles: $link $warning" <<< "$out" ||
diff --git a/policycoreutils/tests/test_fixfiles_spec_file.sh b/policycoreutils/tests/test_fixfiles_spec_file.sh
new file mode 100755
index 000000000000..7e9c0ce3f0ac
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_spec_file.sh
@@ -0,0 +1,172 @@
+#!/bin/bash
+#
+# file_contexts and the files that go with it, .homedirs, .local, .subs and
+# .subs_dist, may each be in another one of /etc/selinux and /usr/lib/selinux.
+# libselinux looks up each of them in both, but only if it is not given the
+# path of file_contexts, which it then takes all of them from.
+#
+# Check that fixfiles without a path, which runs setfiles, uses the files of
+# both directories as restorecon does: it passes an empty spec file, and
+# setfiles has the default file contexts looked up for that.
+#
+# Run a copy of fixfiles that reads a scratch configuration and a scratch
+# mount table, first with a stand-in for setfiles that records its arguments.
+# Then, where a mount namespace can be had for it, with the scratch
+# configuration as its /etc/selinux and /usr/lib/selinux and with the
+# setfiles of this build, to see the contexts that the files would get.
+# setfiles is given -n and changes no label.
+#
+set -u
+
+# The libselinux that setfiles is tested with may be built with sanitizers,
+# which the system utilities used below cannot load: keep it to setfiles.
+SETFILES_LIBRARY_PATH=${LD_LIBRARY_PATH:-}
+unset LD_LIBRARY_PATH
+
+FIXFILES=${FIXFILES:-./scripts/fixfiles}
+SETFILES=${SETFILES:-./setfiles/setfiles}
+BASE=system_u:object_r:etc_t:s0
+OTHER=system_u:object_r:usr_t:s0
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/fixfiles-spec-file.XXXXXX") || exit 1
+# An overlay leaves a directory behind that cannot be read.
+trap 'chmod -R u+rwx "$tmp" 2> /dev/null; rm -rf "$tmp"' EXIT
+tmp=$(cd -- "$tmp" && pwd -P) || exit 1
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+# layout ROOT OTHER_ROOT SUFFIX - put file_contexts into ROOT, and into
+# OTHER_ROOT a file_contexts.SUFFIX that changes the context of fs/dir.
+layout() {
+	local files=targeted/contexts/files
+	rm -rf "$tmp/etc/targeted" "$tmp/usr/targeted"
+	mkdir -p "$tmp/etc/$files" "$tmp/usr/$files"
+	printf '%s(/.*)?\t%s\n' "$tmp/fs" "$BASE" "$tmp/alias" "$OTHER" \
+		> "$tmp/$1/$files/file_contexts"
+	case $3 in
+	subs*) echo "$tmp/fs/dir $tmp/alias" ;;
+	*) printf '%s(/.*)?\t%s\n' "$tmp/fs/dir" "$OTHER" ;;
+	esac > "$tmp/$2/$files/file_contexts.$3"
+}
+
+# run OPTION... - run fixfiles with its output in $out and the arguments of
+# setfiles in $args, without the name of the temporary root of -M
+run() {
+	rm -f "$tmp/args"
+	out=$(bash "$tmp/fixfiles" "$@" < /dev/null 2>&1) ||
+		fail "fixfiles $*: $out"
+	args=$(sed "s|$tmp/run/fixfiles\.[^]/]*||g" "$tmp/args" 2> /dev/null) ||
+		fail "fixfiles $* ran nothing"
+}
+
+# check_layouts - with the files in different roots, and in the same one,
+# setfiles is not given the path of file_contexts.  The real one then finds
+# the entry for fs/dir, also below the temporary root of -M.
+check_layouts() {
+	local roots suffix bind
+	count=0
+	for roots in "usr etc" "etc usr" "etc etc" "usr usr"; do
+		for suffix in local homedirs subs subs_dist; do
+			# shellcheck disable=SC2086
+			layout $roots "$suffix"
+			for bind in "" -M; do
+				# shellcheck disable=SC2086
+				run -F $bind check
+				[ "$args" = "[-v][-F][-n][-q][]${bind:+[-r][]}[$tmp/fs]" ] ||
+					fail "$roots $suffix: fixfiles $bind check runs setfiles $args"
+				[ ! -e "$tmp/real" ] ||
+					grep -q "/fs/dir/file from .* to $OTHER\$" <<< "$out" ||
+					fail "$roots $suffix: fixfiles $bind check: $out"
+				count=$((count + 1))
+			done
+		done
+	done
+}
+
+# private_dir DIR SOURCE - make SOURCE the directory DIR of this mount
+# namespace.  A directory that the host does not have is made in an overlay
+# on the one above it, and never on the host.
+private_dir() {
+	local parent=${1%/*} upper
+	if [ ! -d "$1" ]; then
+		upper=$(mktemp -d "$tmp/overlay.XXXXXX") &&
+			mkdir "$upper/upper" "$upper/work" &&
+			mount -t overlay overlay -o \
+				"lowerdir=$parent,upperdir=$upper/upper,workdir=$upper/work" \
+				"$parent" &&
+			mkdir "$1" || return 1
+	fi
+	mount --bind "$2" "$1"
+}
+
+# with_setfiles - in a mount namespace of its own: make the scratch roots
+# /etc/selinux and /usr/lib/selinux, and run the setfiles of this build.
+# Without selinuxfs, setfiles takes any context and reports each file: with
+# it, that depends on the policy and on the file systems of the host.
+with_setfiles() {
+	if ! { { [ ! -d /sys/fs/selinux ] ||
+		mount -t tmpfs none /sys/fs/selinux; } &&
+		private_dir /etc/selinux "$tmp/etc" &&
+		private_dir /usr/lib/selinux "$tmp/usr"; } 2> /dev/null; then
+		echo "SKIP: the contexts that setfiles finds: cannot mount the configuration roots"
+		return 0
+	fi
+	: > "$tmp/real"
+	check_layouts
+	echo "PASS: fixfiles has setfiles find the file contexts of both roots in $count modes"
+}
+
+real=$(realpath -- "$SETFILES") && [ -x "$real" ] ||
+	fail "$SETFILES is not built"
+mkdir -p "$tmp/bin" "$tmp/fake" "$tmp/run" "$tmp/fs/dir"
+: > "$tmp/fs/dir/file"
+echo "/dev/vda $tmp/fs ext4 rw,seclabel,relatime 0 0" > "$tmp/mounts"
+
+# Record each argument in brackets, so that an empty one shows.  Then run the
+# real program, once the test asks for it with $tmp/real.
+cat > "$tmp/bin/setfiles" <<-EOF
+	#!/bin/bash
+	printf '[%s]' "\$@" >> "$tmp/args"
+	echo >> "$tmp/args"
+	[ -e "$tmp/real" ] || exit 0
+	LD_LIBRARY_PATH="$SETFILES_LIBRARY_PATH" exec "$real" "\$@"
+	EOF
+# Without a mount namespace, the stand-in for mount copies the directories.
+printf '#!/bin/bash\n[ "$1" = -m ] && shift && exec "$@"\n' > "$tmp/fake/unshare"
+printf '#!/bin/bash\ncp -r "$2/." "$3"\n' > "$tmp/fake/mount"
+printf '#!/bin/bash\n' > "$tmp/fake/umount"
+chmod +x "$tmp/bin/setfiles" "$tmp/fake/"*
+
+sed -e "s|^SELINUX_CONFDIRS=.*|SELINUX_CONFDIRS='$tmp/etc $tmp/usr'|" \
+	-e "s|^SETFILES=.*|SETFILES='$tmp/bin/setfiles'|" \
+	-e "s|/proc/self/mounts)|'$tmp/mounts')|" \
+	-e 's|/usr/sbin/genhomedircon|/nonexistent|g' \
+	-e "s|mktemp -p /run|mktemp -p '$tmp/run'|" \
+	"$FIXFILES" > "$tmp/fixfiles"
+[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 4 ] &&
+	grep -q -F "'$tmp/mounts')" "$tmp/fixfiles" &&
+	! grep -q genhomedircon "$tmp/fixfiles" ||
+	fail "cannot redirect $FIXFILES"
+
+PATH="$tmp/fake:$PATH" check_layouts
+
+# The file of old is still named where no root has a file_contexts.
+rm -rf "$tmp/etc/targeted" "$tmp/usr/targeted"
+run check
+[ "$args" = "[-v][-n][-q][/etc/security/selinux/file_contexts][$tmp/fs]" ] ||
+	fail "no file_contexts: fixfiles check runs setfiles $args"
+PATH="$tmp/fake:$PATH" run -M check
+[ "$args" = "[-v][-n][-q][/etc/security/selinux/file_contexts][-r][][$tmp/fs]" ] ||
+	fail "no file_contexts: fixfiles -M check runs setfiles $args"
+count=$((count + 2))
+echo "PASS: fixfiles passes the spec file for the default file contexts in $count modes"
+
+if ! unshare --user --map-root-user --mount true 2> /dev/null; then
+	echo "SKIP: the contexts that setfiles finds: no user and mount namespace"
+	exit 0
+fi
+export tmp BASE OTHER
+export -f fail layout run check_layouts private_dir with_setfiles
+unshare --user --map-root-user --mount bash -c with_setfiles
-- 
2.56.1

