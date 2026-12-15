Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365415;
	b=LVNwnMaJpmPubDVCS+lLUhUG9p2ts21vhsKqCf5U1IcYkK212Q1DYav1XgL+Pgf9sctM
	 8SlBCQxQnhxYLvQcQKA3U2dt9rE4uBQd1euCpoEOXupXtvFHUFNbU0+MF3Y5f16Xi4UqZ
	 oneI5p7BthytLPazym6xmtehzetApwnPDts3Z3jsZUXqrzQLliiqMUahVk7v3fgZhXnP1
	 BYSn+Td2HTc/jXoLw8uwRyzLEjRejlAFq7qTorAsHRGfrLTGrJwnhJpb5oIVu53VyKluU
	 Pj1Y5Ga0PPaenM7waxwKWPO+ViTxzNSJ9WoqXaVuA6sNAAlU71XK/3nC0qI7/GgkaAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
	b=egyhFTzmK94vJoBJo/vMQsedogtqdhWMvjxrIZqx7v7A6tpF+3egcf5ANEuKqvixJp5D
	 0ULu1cMLQoPGafN8mlQnB341eP7AV10VXqhtE9xNRp0fKTf3w6P8n1THu/nqCZZiC/R7n
	 JoBwL2/cDFDWxl9IwUn8s9W81tSyjAlSlgxZZneNqZJBQCBi64+00ishaXQETCjI1uXTD
	 B6TAGs/BkaspsiIHc1zrAwUcnHaFBQdGnE8tSxpGM+ERX1v2AdwWL3v2u5TGTuexeZtiO
	 sE5dGTU7QjPmGJCIqoyCGzhf2XoQ5CghgHFS20gzvRJACmEWAJEIAZcAi6apI3A8+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prBNju4K;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1736F606A322
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1736F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prBNju4K
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-91f0274f88cso13019706d6.0
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365414; x=1797970214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
        b=prBNju4KJiVbKwkj/a8aBQetWp1SsmshriLasRYFmrY/UspfWaesdh29LzP0w/Nkf5
         JyMT11b/XMnDA9+N60RdHw+PdPJVZsnbGxzRNVeKRnYdmT+xcKJA/lZP5SIXd7edNuCd
         1CZvwbg7QjuhuKlFTDbJKq0cWO7+5U73SC3JRs+NHRiPW0GHUpovj5PsFTBDTQ5ta5Cc
         oq8q+/4QZKP8g2481ZDhHOyAqvY7JLgQ4/3bT2SpXDcNNKXQn0g9TlwbOAK960z2uRKp
         +ng1FMNXfnm84/365yhwkIjnwcnYzbw7VXu1QgrtJVLqBQz3pG/ut53fRQcYwYtTeT7I
         an4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365414; x=1797970214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NCBBvHrcHwuMBbdy/XX3cYc7puDtUwBw0FZ3eA/DNVE=;
        b=DOiNEf1m1c2QjqUzLyrOKRt0WgGXJ2p39lqCm2xC6DH06/7s0PFvVBbs+tZdjZhr43
         zBTRU5GCYeLlGY//EtVBUp5RewZBufH5iVdr5gSnWV6nJwWYvqlcddbwxdwb4CZsHxZ4
         Zvlgkl6/8bD5wjwylmETwjpucGTxIYiZ8uxfN3htrXLVt/W9iUjoxFAQsdIL3yRB+ezM
         LKJWxt4mgROxw6roYQX55tOqVbFHkvBp9XJRM/T3Fz6Mm+esLvi9UXBWxvBJS3Pa7pNV
         FLGWUZv9lrw1Kc75tLWuc6pTUzraqSDuIecmjg4mrL5rwcOjI6Y/RbHg51QCeZezU79x
         xBeA==
X-Gm-Message-State: AB4q+uF6Piwur8H3JoL86/0/Bubrjrmh2V8k3YNn0tLz3MfNISe24tcd
	qIV7kWtUrFHgkPA44smG5l4Zdmdg9aCzPboLnO9zd46DV0T6j7kiIMQpbyp7Sj8H
X-Gm-Gg: AZFdTZcohCS8Hl1udMXzKjwxz4CK0QL0FTzeKc2TMWyml+ZdrgikMUQnuSWi6cRaeYQ
	VF5ahx75ZwMoYMIw8oDy0qp04wkPUe0sQIB7SIED02d6vK3a0CAz/EuweDe1Qulc3IinSuLch7f
	TxFaaEHTCXkryG0m7jRJuFX91XWz1j1zl2GFZOvwv1BGXmkJVgYlUwv8iyiNbh4YXfd80pPn42T
	8VyvNFr7L6kBXAx5ki2Obfl1AKnsM+otbNm8LPprwIrd4c9l+d0t/x3th1YVxwCbUu61QxVAKAv
	LHO0BOHMHMuiZOsx7CT9UVgJodWKLeJA7jWxw9AI7dzX6dG7VtL+DaFJmK1n5y0iqQj4uyblJDt
	h5Ok8XM27rIx7OwZuS4b0Xhc6k6f0V+NnF77z0sv4HnTcWiHn8hcQJoH4tYYq5mUiqcPDa7obOC
	1FtIZV1uuC3g2oQs552j6ZeFmv791KpULVRyrcNsbJ9UJ5r0oJN00nK2surKkIHA+d7/3g055f5
	vPVPTNKntNA6xY+88ZwFraNWKECk04hYo68zvRxqRSPfxgfY7HbQbEZmyvkzX0RS2qiC1uYxm2e
	WdDlUnckud86l8SJI72Iq0PPa9Ws9C1XEXX1UD1iQ8xfKCElxNSO5dKEBmT5VQAHROJAUL0aXc/
	caLW8qPAItZDUdqYBllkEHCukVYfZTguyBIf5NviHOYl66vrwfgohBExagC+0Mm7b3HY/IDbZ6Z
	XRwningAeqNDt8WW2hrHuGZMUNG0K43Vp9B/S5o32503Xi7xwwcKHcQiVf7is0XvDEPrmGew==
X-Received: by 2002:a05:620a:a913:b0:949:ba09:c68 with SMTP id af79cd13be357-94d486a9de3mr37600785a.76.1797365414112;
        Tue, 15 Dec 2026 12:10:14 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:13 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 32/42] checkpolicy: add the type after -self to a neverallow target set
Date: Tue, 15 Dec 2026 15:09:27 -0500
Message-ID: <20261215200938.397364-32-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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

set_types() clears its add flag on "-" and sets it again after the type
that follows, so a minus applies to one member of a set. But
define_te_avtab_helper() and define_te_avtab_xperms_helper() consume
"self" themselves and leave the flag cleared, so the type written after
-self is subtracted as well: "{ lib_t -self key_t }" becomes
"{ lib_t -key_t -self }", the neverallow rule does not cover key_t,
and "{ -self T }" covers every type except T.

Set the flag again where the two loops consume self. The other loops
that handle self reject -self.

Policies that write a type after -self now get the neverallow rule they
wrote, so violations that were accepted are reported.

Add test_neverallow_notself.sh, which compiles neverallow and
neverallowxperm rules with -self in every position, to "make -C
checkpolicy test".

Reference: ANT-2026-VYIPN3C4
Fixes: 6f7b0ee6c4ab ("checkpolicy: add not-self neverallow support")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                         |  1 +
 checkpolicy/policy_define.c                  |  2 +
 checkpolicy/tests/test_neverallow_notself.sh | 71 ++++++++++++++++++++
 3 files changed, 74 insertions(+)
 create mode 100644 checkpolicy/tests/test_neverallow_notself.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index dce23de8f6e3..5d8a34b41aac 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -60,6 +60,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_typealias_optional.sh
 	sh ./tests/test_require_alias.sh
 	sh ./tests/test_negative_typeset.sh
+	sh ./tests/test_neverallow_notself.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index 768debba75f7..0f2e471e3405 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -2279,6 +2279,7 @@ static int define_te_avtab_xperms_helper(int which, avrule_t **rule)
 				yyerror("self and -self are mutual exclusive");
 				goto out;
 			}
+			add = 1;
 			continue;
 		}
 		if (set_types(&avrule->ttypes, id, &add,
@@ -2914,6 +2915,7 @@ static int define_te_avtab_helper(int which, avrule_t **rule)
 				ret = -1;
 				goto out;
 			}
+			add = 1;
 			continue;
 		}
 		if (set_types(&avrule->ttypes, id, &add,
diff --git a/checkpolicy/tests/test_neverallow_notself.sh b/checkpolicy/tests/test_neverallow_notself.sh
new file mode 100644
index 000000000000..44df5aae1ea0
--- /dev/null
+++ b/checkpolicy/tests/test_neverallow_notself.sh
@@ -0,0 +1,71 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/neverallow-notself.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+count=0
+
+# compile KEYWORD ALLOWED_TARGET NEVERALLOW_TARGETS
+# Compile a policy that allows app_t ioctl on ALLOWED_TARGET files and
+# forbids it on NEVERALLOW_TARGETS; return the exit status of checkpolicy.
+compile() {
+    case $1 in
+        neverallow) xperms='' ;;
+        neverallowxperm) xperms=' 0x1234' ;;
+    esac
+    printf '%s\n' 'class file' 'sid kernel' 'class file { ioctl }' \
+        'type app_t;' 'type lib_t;' 'type key_t;' \
+        "allow app_t $2:file ioctl;" \
+        "allowxperm app_t $2:file ioctl 0x1234;" \
+        "$1 app_t $3:file ioctl$xperms;" \
+        'role test_r;' 'role test_r types { app_t lib_t key_t };' \
+        'user system_u roles test_r;' 'sid kernel system_u:test_r:app_t' \
+        > "$OUTDIR/policy.conf"
+    rc=0
+    "$CHECKPOLICY" -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+        2> "$OUTDIR/stderr" || rc=$?
+    count=$((count + 1))
+    return "$rc"
+}
+
+for keyword in neverallow neverallowxperm; do
+    # A type of the target set is covered wherever -self is written.
+    for targets in \
+        '{ lib_t key_t -self }' \
+        '{ lib_t -self key_t }' \
+        '{ -self lib_t key_t }' \
+        '{ { lib_t -self } key_t }' \
+        '{ -self key_t }'; do
+        if compile "$keyword" key_t "$targets"; then
+            echo "FAIL: $keyword app_t $targets accepts access to key_t" >&2
+            exit 1
+        fi
+        if ! grep -q 'violated by' "$OUTDIR/stderr" ||
+           ! grep -q 'app_t key_t:file' "$OUTDIR/stderr"; then
+            echo "FAIL: $keyword app_t $targets: unexpected error" >&2
+            cat "$OUTDIR/stderr" >&2
+            exit 1
+        fi
+    done
+
+    # Types that are absent from or subtracted from the target set are not
+    # covered, and -self does not add them.
+    for case in \
+        'lib_t:{ key_t -self }' \
+        'lib_t:{ -self key_t }' \
+        'key_t:{ lib_t -self -key_t }' \
+        'key_t:{ lib_t -key_t -self }' \
+        'self:{ lib_t -self key_t }'; do
+        allowed=${case%%:*}
+        targets=${case#*:}
+        if ! compile "$keyword" "$allowed" "$targets"; then
+            echo "FAIL: $keyword app_t $targets rejects access to $allowed" >&2
+            cat "$OUTDIR/stderr" >&2
+            exit 1
+        fi
+    done
+done
+printf 'neverallow -self: %s target set cases passed\n' "$count"
-- 
2.56.1

