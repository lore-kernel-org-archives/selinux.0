Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492082;
	b=hEGhFf+0pUhodJOtKKwwq1ed6mHaxyjTpDgyScXbuL6iVuQBhT5IcTJ+PVwFEEpP3VX6
	 kqVYr0Ow6igwZfq1xMlQ9ce5MVych4K12fZob4Ydf3AeuGxwK53PFJsp7mSXdSYPWQfti
	 //XkoYtR3Nsj46FZ9rJTOi6O7Cj/g72diP+PONnK5+VyfwOhPAzkDTgdLTp2Z2MNIk3DV
	 pLkUtNcwZsw4MXEZ1jJeEC8U6mOUJHZhseg3ibkNMqAYnH+OxJKT13iz/AeHaBvce+KUx
	 LauSbIJXFVJTJhnv/ECaNgagyp75LSNgky+LeeNe5FB5jSYGNR7Diz4H5/uBe4rWjwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OXnj0Fi7A6KN4Kjtr5IJcnOhePOmMaE6bC0hs8/8eKw=;
	b=Dkrj7RQc8L46BA/XfaW2RklbNeCoYA2e99VAaSgnDhm9u2liQVpLq8CV4fXBmJob8HJR
	 HVsBNM/jxfCEJY/OKoiykqTkpwMttZ2WOXlp3RbKTqjWqk2iHgYqFbA38JnQfqv/grItC
	 pMNgKYhbNNFiHHBDqLfolkWCVu2DS5BjmPT1/EnnLC1D64foiUcFVY1trNoCp7PzkFn4Z
	 ffCcr72dhuTJBclrAQLgz0b9DBk+NGeJH/uetzwEVrmMrw7a+VhoWwdgS4Hrd2jQjn2E5
	 JPJS2lRi9RuppZUDlpr5UiU8A2fPvO5qWxfYEPvxDtG49L66n7/Z79wxR3lPoBeyfJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaRKxEEv;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60AC3606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60AC3606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aaRKxEEv
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924824cbf5eso63674596d6.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492081; x=1799096881; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OXnj0Fi7A6KN4Kjtr5IJcnOhePOmMaE6bC0hs8/8eKw=;
        b=aaRKxEEvaAar6zsb1hbAXsk6lufbyXykfoPztZy+HrJiFWPmjbaH5BIREWvT7TN/+h
         RmtxRikw0x1lllWI0iuoxRpUbEmC/Qk/0Ht5+mseXay309xTNXCdkdQu8l5BYKHxmGhe
         smM99iw++3K9EGbzrfj2ZCRUD+UrPU5Ul6Itlf47xpFMsysdoX+Z+dU1J6m+/s2dJMDJ
         ws3h0NnqzZWOaXauh/ABekMYXVrMfGkbqM+AWNydPd0IOIr/UG25lpa284spoS9anopy
         6U22GqFqlVFW+3a0w03z1+60sCrPVhlnPY/gV0F+ov8NHR7+FMt91s03iqRMA48HJ8Ni
         tbfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492081; x=1799096881;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OXnj0Fi7A6KN4Kjtr5IJcnOhePOmMaE6bC0hs8/8eKw=;
        b=ke7qy27EEKBLBHXxpW9E0LVcMMcw6RQSjTL46SiK8dO+hq5gG4nYxXB8cx3+ycjZNf
         DImwMuVvxee/gDRgbo5UnjRjfF5+UyLpUCmsa41s7GzV4duf7zVHEHDgoG3Pk/TfJiuA
         qKapnNGlf0Ff2SUmi2PCri1mNGfI6/YSBll/ivPjl6sE05jhvgmDg11jotGiclC3ZjJw
         BoXtly09kkapXpZLdGNU/HQA6hKlsAzukB4gcfIV2zX1lZ/JS8WsJVpjS7DEBMVCVCfy
         mzd2F0o3IRgb0RUCEfN9b0mEaTzk3ZM7UPYdjNilz29e+bHvn6Ke0ghWI9QLOG6YF/0V
         t0UA==
X-Gm-Message-State: AB4q+uGnvpxbK5Xa+aaqlUWaUZ15NTj7oAC3r898P2j59q/d/id8l1VW
	ZCKrkCDPB2rG17yRrpE7uzm4DBaJ8eobh+KPz0XryowwrSb/x1WGQ251mz30ZNXV
X-Gm-Gg: AZFdTZezIhb/ASRetsq7aW3IxYP7TuL0MSOSV1Mds4UWC4LmgnbwC+b8TJ2jZtLYr1C
	To8PQa8RZfHz5OXRW1KJ1xNpdBYa3cMi969vcxkCWJGa/0h4vIixPHX7vntdE5Jo7vxBAQ02UQd
	6+4g353Vlo7JlIUWFyf6NPxVF8DIke+RX7HRltJxM8D85UPdfv///rTTZ932qEXlihKV0SuCdTH
	PPfSRd3gEueNxkldbC33sVzH2IqeL9zytetR60PYIZcDxAoBq5Oo8fsRS70s5zsL0S9KFY3xCQE
	6usSAMbdtXaP3em81OI1MeOg08uzxkcB4IliBZzrZTx8PVwdf5ZqlS91c52zMyqyaQh9NMrSO/v
	vKK9pLBUAtXQ3cVSuu1SlNPG3rwWJxW8smr3T1XLUVNnB5ypDGXwPFOfh5GyHhb9XcgdAcjiBuy
	hSKm3yGKDD75FkBtfFuQIhZ9g69bQJPPCEkj6FyG6j4HIuiNV9SdYxl/5V9WXOUan830AS6CG6V
	TCTN2rQmUGR9YQo/FWDyM/bqAV4ZWvNtv+NJkyJfnhnAnpGnW0pAAnjNpXgDjMc2cJSd5efLAMA
	Aifd5P59VIWdRe3pUA/rnqsNt/TUCtrUQGUHhsejwoS3FL0Xd/Ep8t38axZCmbbmS6GotBu+i9j
	ySjk9KPolQk2NAZfOLyoiOqOkVlmE3GLAm5vLajdvG5oTUolmulRI648nPzhUgQKxDk/sJr1QhX
	bySt4E56PnRBEmvA9GJlj4kKpX6g8wyAYq96zEGElqOhcKmSPWzcAbtyePHFyMhWiZEKwU
X-Received: by 2002:a05:620a:17a8:b0:94c:96cb:96fd with SMTP id af79cd13be357-955a1c82586mr3882224785a.16.1798492081376;
        Mon, 28 Dec 2026 13:08:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 088/423] checkpolicy: do not widen the range of a user from an optional block
Date: Mon, 28 Dec 2026 16:00:39 -0500
Message-ID: <20261228210648.3758819-88-stephen.smalley.work@gmail.com>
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

A user can be declared in optional blocks and, after them, outside of
the blocks.  With audit_t declared nowhere, so that the block is
disabled, checkpolicy -M compiles

    optional {
        require { type audit_t; }
        user staff_u roles audit_r level s0 range s0 - s0:c0,c3;
    }
    user staff_u roles staff_r level s0 range s0 - s0:c0;

to

    user staff_u roles staff_r level s0 range s0 - s0:c0,c3;

without a message.  The role of the block is left out, but its category
c3 is in the range of staff_u.  Categories in the default level and in
the low level of the block are kept in the same way, and so are those
of a block in a disabled block.

Since commit 6f2b689f63ec ("checkpolicy: Fix MLS users in optional
blocks"), define_user() copies the level and range of a declaration in
an optional block to the global datum of the user, so that a user that
is declared in blocks only has them there, and adds the categories if
the datum has a level already.  The declaration outside of the blocks
is parsed into the same datum, after all blocks, and adds its
categories to what the blocks have left there.  Expansion was expected
to report category sets that differ, but it compares the datum with
the declarations of enabled blocks only.  And as the datum has the
categories of all declarations by then, an enabled block that states
more categories than the declaration outside of the blocks is equal to
it and gives them to the user as well.

Drop the level and range of the global datum when the first declaration
of the user outside of the blocks is parsed, which is the one that
finds the datum without roles.  The level and range of the user are
then the ones that are stated outside of the blocks.  A disabled block
has no effect on them, and an enabled block that states another level
or range, with more or with fewer categories, fails the expansion.  The
same holds for a module that declares the user in a block and outside
of the blocks.

A policy whose enabled block has more categories than the declaration
outside of the blocks, which compiled with the range of the block since
that commit, is therefore refused now, with "Error while expanding
policy" like any other difference.

Not changed: a user that is declared in optional blocks only still has
the categories of all of them in the global datum, so that a disabled
block with a category that the enabled ones do not have fails the
expansion.  A module with such a user still adds them to the user of
the base when the two are linked.  Several declarations of a user
outside of the blocks still add up.

Reference: ANT-2026-41SBGTSK
Fixes: 6f2b689f63ec ("checkpolicy: Fix MLS users in optional blocks")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 checkpolicy/Makefile                          |   1 +
 checkpolicy/policy_define.c                   |  16 +++
 checkpolicy/tests/test_user_optional_range.sh | 117 ++++++++++++++++++
 3 files changed, 134 insertions(+)
 create mode 100644 checkpolicy/tests/test_user_optional_range.sh

diff --git a/checkpolicy/Makefile b/checkpolicy/Makefile
index 45f73adc0e25..b64e07b80278 100644
--- a/checkpolicy/Makefile
+++ b/checkpolicy/Makefile
@@ -67,6 +67,7 @@ test: checkpolicy checkmodule tests/test-type-enabled
 	sh ./tests/test_nlmsg_ranges.sh
 	sh ./tests/test_typebounds_alias.sh
 	sh ./tests/test_nested_attributes.sh
+	sh ./tests/test_user_optional_range.sh
 
 tests/test-type-enabled: tests/test_type_enabled.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -o $@ $^ $(LDFLAGS) $(LDLIBS_LIBSEPOLA)
diff --git a/checkpolicy/policy_define.c b/checkpolicy/policy_define.c
index ae86f6a162d9..416b95c79923 100644
--- a/checkpolicy/policy_define.c
+++ b/checkpolicy/policy_define.c
@@ -4779,6 +4779,22 @@ int define_user(void)
 		hashtab_search(policydbp->p_users.table, (hashtab_key_t)id);
 	free(id);
 
+	if (mlspol && usrdatum == usr_global &&
+	    ebitmap_is_empty(&usrdatum->roles.roles)) {
+		/* Only a declaration outside of the optional blocks gives
+		 * roles to the global datum, so this is the first one. The
+		 * blocks have all been parsed by now, and the level and
+		 * range in the datum are what their declarations have left
+		 * there, see below. Drop them: the categories of this
+		 * declaration would be added to those of blocks that may
+		 * be disabled. An enabled block that states another level
+		 * or range is an error during expansion. */
+		mls_semantic_level_destroy(&usrdatum->dfltlevel);
+		mls_semantic_level_init(&usrdatum->dfltlevel);
+		mls_semantic_range_destroy(&usrdatum->range);
+		mls_semantic_range_init(&usrdatum->range);
+	}
+
 	while ((id = queue_remove(id_queue))) {
 		if (set_user_roles(&usrdatum->roles, id))
 			return -1;
diff --git a/checkpolicy/tests/test_user_optional_range.sh b/checkpolicy/tests/test_user_optional_range.sh
new file mode 100644
index 000000000000..8377d4fe9314
--- /dev/null
+++ b/checkpolicy/tests/test_user_optional_range.sh
@@ -0,0 +1,117 @@
+#!/bin/sh
+set -eu
+
+# A user can be declared in optional blocks and outside of them. The level
+# and range of the declaration outside of the blocks are those of the user:
+# a block must not add categories to them, least of all a disabled one, and
+# an enabled block that states another range is an error.
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+CHECKPOLICY=${CHECKPOLICY:-"${BASEDIR}/../checkpolicy"}
+OUTDIR=$(mktemp -d "${TMPDIR:-/tmp}/user-optional-range.XXXXXX")
+trap 'rm -rf "$OUTDIR"' EXIT HUP INT TERM
+
+# missing_t is declared nowhere, so a block that requires it is disabled.
+off='require { type missing_t; }'
+on='require { type staff_t; }'
+global='user staff_u roles staff_r level s0 range s0 - s0:c0;'
+count=0
+
+# write_policy BLOCKS DECLARATION: an MLS policy with the optional blocks
+# and, after them, the declaration of staff_u outside of the blocks.
+write_policy() {
+    {
+        printf '%s\n' 'class file' 'sid kernel' 'class file { read }' \
+            'sensitivity s0;' 'sensitivity s1;' 'dominance { s0 s1 }' \
+            'category c0;' 'category c1;' 'category c2;' 'category c3;' \
+            'level s0:c0.c3;' 'level s1:c0.c3;' \
+            'mlsconstrain file { read } ( h1 dom h2 );' \
+            'type kernel_t;' 'type staff_t;' \
+            'allow kernel_t self:file read;' \
+            'role system_r;' 'role system_r types kernel_t;' \
+            'role staff_r;' 'role staff_r types staff_t;' 'role audit_r;' \
+            "$1" \
+            'user system_u roles system_r level s0 range s0 - s1:c0.c3;' \
+            "$2" 'sid kernel system_u:system_r:kernel_t:s0'
+    } > "$OUTDIR/policy.conf"
+}
+
+# compiled EXPECTED BLOCKS DECLARATION: the policy compiles and staff_u is
+# as expected in it.
+compiled() {
+    write_policy "$2" "$3"
+    "$CHECKPOLICY" -M -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+        > /dev/null
+    "$CHECKPOLICY" -M -b -F -o "$OUTDIR/kernel.conf" "$OUTDIR/policy.bin" \
+        > /dev/null
+    actual=$(sed -n 's/^user staff_u roles \(.*\);$/\1/p' \
+        "$OUTDIR/kernel.conf")
+    if [ "$actual" != "$1" ]; then
+        printf 'FAIL: %s\n      %s\n  expected: %s\n  actual:   %s\n' \
+            "$2" "$3" "$1" "$actual" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+# refused BLOCKS DECLARATION: the policy does not compile.
+refused() {
+    write_policy "$1" "$2"
+    if "$CHECKPOLICY" -M -o "$OUTDIR/policy.bin" "$OUTDIR/policy.conf" \
+        > "$OUTDIR/output" 2>&1; then
+        printf 'FAIL: accepted:\n  %s\n  %s\n' "$1" "$2" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+compiled 'staff_r level s0 range s0 - s0:c0' '' "$global"
+
+# A disabled block leaves nothing behind: no role, no category in the
+# default level or in either end of the range, and no other sensitivity.
+compiled 'staff_r level s0 range s0 - s0:c0' \
+    "optional { $off user staff_u roles audit_r level s0 range s0 - s0:c0,c3; }" \
+    "$global"
+compiled 'staff_r level s0:c0 range s0:c0 - s0:c0' \
+    "optional { $off user staff_u roles audit_r level s0:c1 range s0:c1 - s0:c0.c3; }" \
+    'user staff_u roles staff_r level s0:c0 range s0:c0 - s0:c0;'
+compiled 'staff_r level s0 range s0 - s0:c0' \
+    "optional { $off user staff_u roles audit_r level s0 range s0 - s1:c0; }" \
+    "$global"
+compiled 'staff_r level s0 range s0 - s0' \
+    "optional { $off user staff_u roles audit_r level s0 range s0 - s0:c3; }" \
+    'user staff_u roles staff_r level s0 range s0;'
+# also when it is one of several blocks, or in another block
+compiled 'staff_r level s0 range s0 - s0:c0' \
+    "optional { $off user staff_u roles audit_r level s0 range s0 - s0:c2; }
+     optional { $off user staff_u roles audit_r level s0 range s0 - s0:c3; }" \
+    "$global"
+compiled 'staff_r level s0 range s0 - s0:c0' \
+    "optional { $off
+       optional { $on user staff_u roles audit_r level s0 range s0 - s0:c2; }
+       user staff_u roles audit_r level s0 range s0 - s0:c3; }" \
+    "$global"
+
+# An enabled block adds its roles and has to state the same level and
+# range, in whatever way the categories are written.
+compiled '{ audit_r staff_r } level s0 range s0 - s0:c0' \
+    "optional { $on user staff_u roles audit_r level s0 range s0 - s0:c0; }" \
+    "$global"
+compiled '{ audit_r staff_r } level s0 range s0 - s0:c0.c3' \
+    "optional { $on user staff_u roles audit_r level s0 range s0 - s0:c0.c2,c3; }" \
+    'user staff_u roles staff_r level s0 range s0 - s0:c3,c2,c1,c0;'
+refused "optional { $on user staff_u roles audit_r level s0 range s0 - s0:c0,c3; }" \
+    "$global"
+refused "optional { $on user staff_u roles audit_r level s0 range s0; }" \
+    "$global"
+refused "optional { $on user staff_u roles audit_r level s0 range s0 - s1:c0; }" \
+    "$global"
+
+# A user that is only declared in blocks has the range of those.
+compiled 'staff_r level s0 range s0 - s0:c0,c3' \
+    "optional { $on user staff_u roles staff_r level s0 range s0 - s0:c0,c3; }" ''
+compiled 'staff_r level s0 range s0 - s0:c0' \
+    "optional { $off user staff_u roles audit_r level s0 range s0 - s0:c0; }
+     optional { $on user staff_u roles staff_r level s0 range s0 - s0:c0; }" ''
+
+echo "PASS: users in optional blocks ($count cases)"
-- 
2.56.1

