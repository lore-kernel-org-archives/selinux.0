Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492105;
	b=Qhuk8G7TUpd0XuDkh1YyYKuwWlDWO8JHR8rsnbTh/8x1Zuv/3A/El5EKyUG53tj2XGb1
	 Y5+ZWUx0Id9+NzwRKPb8fWIcF0kWoD4/sJHu0sUdpV+Q/Lyxr5fieiirB5/YcnXK0+Vvn
	 KTfnnpoBxy+mv4hz78KCu9or2aIxltGZdxKl/5EGOA5QJ56xXjJudY4rH9dpX37tZVro3
	 dnrxzsdRjR9M8+Lj3pUB/lO3V/ApRADwpTGjUhlkDrw7E4ZoKMjWpQsNtc1wwUvdt2fgg
	 1hLrujBS1s6gRrguCesgCCfq/hsrI+osOs7eJEiYkoxFwsxXsAZK3VpaTH7++/Ulzxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E9s2oESrB59+KVAZ37tIWW2zn+hlUxnxHkR7ueKCuTQ=;
	b=g0a5NvcF9uWlyrwbxQ2et5au3iPDLn1O3cHhsCXnzDbexjqj/d9Onmw7Kk17UI5HZuET
	 GaT8PE22UveeG1zVTeD5Xs2HR1tG0gMg2+9fA4BWvQ/zCYlyM/gW3YzEc3sEicRiz98xF
	 CHj0eDKcEahjX00igHgUlxWkJ49xWxikoR/+JWPsaMtpMzt9eofZIe33E3RSP31Q4U/RJ
	 JqXyPkv6j7knXddsZ1D22umohq7Vxac/pWOMUjoNRdTfJhpbyVtYznl4DbP6K9qnwUKUq
	 8cFEntGFacLPgDyQBZKPLsGsVctB48+4nnKSXT09zHmy8iTwTjDlg9rMg3p4YrlYR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goM53ObD;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C59B9606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C59B9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=goM53ObD
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-9545d18b1bdso622555885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492104; x=1799096904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9s2oESrB59+KVAZ37tIWW2zn+hlUxnxHkR7ueKCuTQ=;
        b=goM53ObDd34A2NyjDPP3gdYTUUTfUc5SZ7ervmalMONPJEZiFgbpmdARzn7mganFoZ
         nFrxlOndLu/o5DDcOcjyCP/nXOkIU/49hiUyv73bdkWdGavgULGO0dRXBsjf1EnaNXbM
         C9ixrWaoibyvxs0lR73s+FLSlDfpmSxSlr5H0mUEs7uTHbH2AnOXNSmKPqpPUAtLrvFc
         zWbGZITZYrcwg0T2RGVtYGYRouPlxWGu8Me/SOUf5+zM1wxxwF6UlFK79b4c4nJxiKAU
         UiEMsOhELnpmMP7opUNGlEJz9XxE2xJXbrquJ1BCiTLuQt21HrlKcluL+apV5u/HLLD9
         c1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492104; x=1799096904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E9s2oESrB59+KVAZ37tIWW2zn+hlUxnxHkR7ueKCuTQ=;
        b=0dujcFGGz2I539EKBkPrF+zeIzlThaj2qoFRKqsKFcg/u7zaDBA73lLnMddlQUT65t
         b+sOFB+AoYinUsXTT068b/GccarB4/biQ88oWumyjoC9/b6HoY0Xaa3zlj4glQvp1aAd
         sQTkJQ+6DNBIDaSFL6yJVLDzB7wegNPME70NU8Il41dPD/pEHCl+DPWHtWYG29SCbMkT
         PiXcflVJTH7GIws08zwyeIkmL3uPl1N0vhalBLhoJpO4aNfZGIuLlrpIH/DWiYDFRq8f
         OjlnYWFx/E1wO3INLsw3ebCWLgAXfBory6I69B7Rkr1z5CE+o02BAJJ6d2OTP/Fkniqt
         9oHA==
X-Gm-Message-State: AB4q+uGPp1UvCqVdPgcjHG13uYAmIrFXe5Ni+PRInKn6H4Mafa5i+EaW
	WQJYyY2iBJDbOaa1IT64I7v2HeGT7jJ/+JVgmTiERiRa8gmwMJyye2KJndRZNLvN
X-Gm-Gg: AZFdTZdtONccm2FuHFkLiGrK534DfECMqY4EecEKqxRcMQDWFoIbEt9T0lGezo4V36I
	/reST0WYzdxrcFDI/cMCDFEsm5mKUclNGnmFg3hVEp8YD06yk/DCRJOEFbPkMnUUmvZk+eHhxtk
	2eaPNYsgQ7FEKAtsnDVbrJ3P48BmLHQZTC5jx66PCcqvDwe8owTS3+/p22Jnd8SdsyGlIffZgwY
	n7zP1YLKH9TTSoB3ScIsqmLbqREJ5LaEwdEFXR6MUhNwzHzi4nWCe5DXwxFZo2J/KpoAo2GcY7E
	nAjDbmaEXq5EswGg8gY4d9xU4jOgEAKyWtX7Rh67nH5Kuclp+rfwFP3gwD3KQuFvUdUSRuy96uH
	etBkXfuVpcTogLWZRdT06/BzXfwNrPweWp+YIoQYVVy8DUvB/1+oq3Ygdn0GfBZzoavj8Z7ayeY
	I1dXyxT8cAJvseNMWUrQFZff6rmoBmUTvJ+7ROG9eHhB8JEAbbNiymfQ8cwEcB3b+4twE5ZqQoF
	EBQZl/ETMjHlMC07738WLsLCK0nUfeKFNMwevzPOzqG2aZO5d3FN5wPlWaBhsM+q5xAXxIdeJbx
	gLaSO/WCv3Vzg9J3BYIV/hMyoUFv9BMpRGpYLRmBwXYyFPjwcKHdawLBPp/rYtFi87dcTIZYo8D
	6VIAqV7Nz8gnCQGbdggr39wUerTTIuUxPOrx0BHrxSMhSbP41z9/6SgJGV8wCUKQk6K0sI7b0XQ
	Zmx+ISzH6w5YZJLbZCPXEtwBRLmM6s+ZTGC1MvrppKSVB9hiJqka1ai9MIzrT9LhuvDsPe
X-Received: by 2002:a05:620a:a501:b0:94c:9869:262e with SMTP id af79cd13be357-9562bc24616mr2898972285a.79.1798492103680;
        Mon, 28 Dec 2026 13:08:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 123/423] checkpolicy: let a role dominate itself wherever it is first declared
Date: Mon, 28 Dec 2026 16:01:14 -0500
Message-ID: <20261228210648.3758819-123-stephen.smalley.work@gmail.com>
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

A role whose first declaration is in an optional block that ends up
disabled does not dominate itself in the policy that checkpolicy
writes:

    optional { require { type missing_t; } role test_r; }
    role test_r; role test_r types test_t;

For such a role and itself "r1 incomp r2" is true and "r1 dom r2" and
"r1 domby r2" are false, so a constraint with these gives the wrong
answer.

declare_role() sets the bit of the role in its own dominates set only
at the first declaration, and only in the datum of the block of that
declaration.  If that block is disabled, the set is empty in the
kernel policy.

Set the bit at each declaration.

Reference: ANT-2026-YIE7IHDO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |  1 +
 checkpolicy/module_compiler.c                 | 14 ++---
 checkpolicy/tests/test_role_self_dominance.sh | 55 +++++++++++++++++++
 3 files changed, 63 insertions(+), 7 deletions(-)
 create mode 100644 checkpolicy/tests/test_role_self_dominance.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 444bf7b57cfc..b2041675eacc 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -66,6 +66,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_empty_allowxperm.sh
 	sh ./tests/test_nlmsg_ranges.sh
 	sh ./tests/test_typebounds_alias.sh
+	sh ./tests/test_role_self_dominance.sh
 	sh ./tests/test_nested_attributes.sh
 	sh ./tests/test_user_optional_range.sh
 	sh ./tests/test_filename_trans_self.sh
diff --git a/checkpolicy/module_compiler.c b/checkpolicy/module_compiler.c
index e25ab1bea24e..77aadd20203d 100644
--- a/checkpolicy/module_compiler.c
+++ b/checkpolicy/module_compiler.c
@@ -368,13 +368,13 @@ role_datum_t *declare_role(unsigned char isattr)
 		}
 	}
 
-	if (ret == 0) {
-		ret2 = ebitmap_set_bit(&dest_role->dominates,
-				       dest_role->s.value - 1, 1);
-		if (ret2 != 0) {
-			yyerror("out of memory");
-			return NULL;
-		}
+	/* a role dominates itself; dest_role is this block's own datum and
+	 * an earlier declaration may be in a block that ends up disabled */
+	ret2 = ebitmap_set_bit(&dest_role->dominates, dest_role->s.value - 1,
+			       1);
+	if (ret2 != 0) {
+		yyerror("out of memory");
+		return NULL;
 	}
 
 	return dest_role;
diff --git a/checkpolicy/tests/test_role_self_dominance.sh b/checkpolicy/tests/test_role_self_dominance.sh
new file mode 100644
index 000000000000..7a36765a7d58
--- /dev/null
+++ b/checkpolicy/tests/test_role_self_dominance.sh
@@ -0,0 +1,55 @@
+#!/bin/sh
+#
+# A role dominates itself, whichever of its declarations are in blocks that
+# end up enabled. Role dominance is not part of the decompiled policy, so ask
+# the security server in checkpolicy's debug mode: with the constraints below
+# a role must be allowed read and denied write on itself.
+#
+
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/role-self-dominance.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+role='role test_r; role test_r types test_t;'
+user='user test_u roles test_r;'
+enabled="optional { require { class file { read }; } $role $user }"
+disabled='optional { require { type missing_t; } role test_r; }'
+
+# context_to_sid hands out SID 2, the kernel SID being 1; then
+# compute_access_vector for that SID on itself.
+printf '%s\n' 2 test_u:test_r:test_t 0 2 2 file q > "$OUTDIR/commands"
+printf '%s\n' 'sid 2' 'allowed { read }' > "$OUTDIR/expected"
+
+count=0
+for variant in global disabled_first disabled_last \
+    optional disabled_then_optional optional_then_disabled; do
+    users=$user
+    case $variant in
+        global) decls=$role ;;
+        disabled_first) decls="$disabled $role" ;;
+        disabled_last) decls="$role $disabled" ;;
+        optional) decls=$enabled users= ;;
+        disabled_then_optional) decls="$disabled $enabled" users= ;;
+        optional_then_disabled) decls="$enabled $disabled" users= ;;
+    esac
+    printf '%s\n' 'class file' 'sid kernel' 'class file { read write }' \
+        'type test_t;' 'allow test_t self:file { read write };' \
+        'role system_r;' 'role system_r types test_t;' \
+        "$decls" \
+        'user system_u roles system_r;' "$users" \
+        'constrain file read ( r1 dom r2 and r1 domby r2 );' \
+        'constrain file write ( r1 incomp r2 );' \
+        'sid kernel system_u:system_r:test_t' > "$OUTDIR/policy.conf"
+    "$CHECKPOLICY" -d "$OUTDIR/policy.conf" < "$OUTDIR/commands" \
+        > "$OUTDIR/output"
+    if ! grep -e '^sid ' -e '^allowed ' "$OUTDIR/output" |
+        diff -u "$OUTDIR/expected" -; then
+        echo "role does not dominate itself: $variant" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+done
+printf 'PASS %s role self-dominance cases\n' "$count"
-- 
2.56.1

