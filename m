Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492077;
	b=zSXHZUIoL7UJn2CGFSHrtPsxeJac28XDsApmfFdyiSAwlJsBpiTydaqez0CV3dow6qLY
	 kNwJQCbC0ZLhnXFbfw+ITh20JJq/GwJOpUw5ZZtXzwVRs7qLJfrDBxCRxemhiz9nceIPY
	 nsx0jcJPHXmvswyBd/At+vJtm4AM81KwvKtRlVbT2M1S+CE7h3kL9y5JyFGt0tuxzuN7s
	 21xK4wBATrUm8E0+zndsFysjqiOwyAFoBBiormKPjcrDwD97KBCRY8PM2flmqcO08OqTr
	 Pic8Os+A3W6dY4uixAOYn8fbQbn0ZJ1sEnbChQY4eMmHpcy0UP7IPFW5uk+z+i7N76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C23Au50sEo9OI7yVp+QKpKzNLVDYKsMSHduNlkSVvsQ=;
	b=ysDciuP7+7bPJzkD3Q9Z43qvS94AXtyHwsgrNDA51dNJeDjvPm1toLR21GSdEAOBgipH
	 yyJFiEzCVubiUd/qK5PRWJbdQmX+iZ/7cVAUVTwTChJLlWriYKdeYUX7//HSp4b8/oHb5
	 kxNKycIPcNZx0fATuen6A2yQpb0hmXDbCm83qobmBcWR3NekpHdc+C4aPkdWx6Z0AVMz/
	 yKzJK3nSlCzIymVdrECH3+deEr3c4fnXkICGoAELAsVMXWcDlpWcVtXpBl1jRIdd4ZJVZ
	 tUjONwDN44LnYcOHKnJHhWfULGZpx7cGejWVjk6v2THnnNyymicPB1bm95N2rnpaK6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OA116CwP;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FEB606A69C
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31FEB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OA116CwP
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95275a6db79so579452885a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492076; x=1799096876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C23Au50sEo9OI7yVp+QKpKzNLVDYKsMSHduNlkSVvsQ=;
        b=OA116CwPdWTgD1MdMPqxSTCft/OWeXMlK+4e6X8/qnvaa8FyY2MXJmuBg6f410fsa/
         RsNt8XhN9ZtKgs5IWSSzuDamVAqI9JbLg2yp/PbMbNr+uayoJgxtrYyVD2lVbEtWQW8p
         OJcQhchN7sfPs1gpv/dlG7zMYvpRiEQbzX/5jqEcOAoKU0S6rUQS6Xvvzs5Aad1og4wq
         ubjfck7KPnv3F0hkA97IJevK9cBmK3bUcIjSCMbcZOtq1Lx1PxsmlbDC7gH3400Ac4rn
         HcAmYHZ2EfmY0gNrR9lC1F25csRObOb4uZOiFoEzjNO29L1vh1gso9m4MPzaLYrK2V3W
         MjQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492076; x=1799096876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C23Au50sEo9OI7yVp+QKpKzNLVDYKsMSHduNlkSVvsQ=;
        b=n65Ut4GUJjwkbvhS26b1wJz1w6g4C75WWyjeTJklSycvvkft/5KrnhYr7cBpCp5fOw
         pOSHBLAa/ElkTPBLDVspHQdNfeR/5Z3IRVO/voh+p2BuVy8HBzrhC/xzVDiB1gzX6GXV
         VVo1yYNpcV8ZLD/ULfQ7s9nh5yfWIHEP01+CE7rg+rhELmEVviAOxv55tBwhInH5jWCq
         IihEDHqew5R/QE/tIYTo+PSsiOaMLoBxKnjahT1wCl7s79wvAWYhoTv1CUV7JFQGYlry
         GBpiAj9ghjV1Yefn0/7o4bwhrmVhfn4cDnVj8dNFh9FKgFsEiWHVzwXsUlC/fuNncbc9
         HFLA==
X-Gm-Message-State: AB4q+uEavRhj46+r8mZL/yEQvYHL8Oj5SlMRva/qcrunVndrmrZXknci
	V+gSnUKVGEYvl0U/vzsdq88Pk9vhdmrl8SA1gOJzpT0xRvb0yp/gQ87Ff8VuiCs4
X-Gm-Gg: AZFdTZecublQGq94tKU7DL5Q2c9iZPbXYWZywA1geSlkT/KXpqQS3NN9uj5FrWk5Sgb
	lOIf2FCSuKz54IdeMLa2IasnHM3ChMLjK3RbWQRaqP/Yhkj0NzsaClVlAEajV6GKVte2sYWyNLL
	3xvhlh9qloftGhp6ArwMMQwtGUS4+huvgJyEej2c97Q2a1N+7MI2LrD6hWRyn1WC7tNmKPCCgsu
	AajkQDplLgXy/P8uylvrPL46kz+egh6SQ5NE27jw/3Yp+5oSSQt/X7O3A5UaQyRKP0ffZCfltTh
	7hwEuP9IPWWrNpvXu35QWuwgukQGKbgX6UKfxyw7hYwlzkaFxZ2EU7zyLmIaaiASFynJgdsMnsG
	vtv8EpB8PG/HgzPrGT4ttedG+u/hlWloUnoYzVvQ5GvOFA79qJKDepVfWXAkVesQon4g/Fn5/0v
	UMJg0PBzsYVh4cIxonmKNmCQv5tgOc2HwmZtL1hjabjvqsFbxJMCzsaKJfqiSMRMNG+nYm4bFB3
	N7GZ9DEuDw1LuJTMRU3fZ3nCwaxEltxODGcDfIRPjTC/qjQKWOjbEd13QZ15P+iwzO5Y4jK9psv
	YrfSidRd+Awm9i/CFrOLEGZBoLWg9kvYbK/J20cif1HSLUXGRr7JcqMzAX/LiY1IjUio3pFQpnX
	KZcNCShBIBT1U6d4WfBjSNHo4NEUOmvom7EZonXmwmlbsIy1FpkYRlMR1+pcOStcuYGh5QeYj2V
	GMhBOO4EEBMa6qTcw/w0c+Y5mM0uk+XHivKitdVkHHq4YjNISDh981cCY3gCaxiZOf1ten
X-Received: by 2002:a05:620a:4448:b0:953:1304:ad1f with SMTP id af79cd13be357-95628aaaf3fmr3768022585a.1.1798492076143;
        Mon, 28 Dec 2026 13:07:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:55 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 079/423] libsepol: order a netifcon pattern before the patterns that cover it
Date: Mon, 28 Dec 2026 16:00:30 -0500
Message-ID: <20261228210648.3758819-79-stephen.smalley.work@gmail.com>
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

With the netif_wildcard policy capability the kernel gives a network
interface the label of the first netifcon entry whose pattern matches
its name.  secilc sorts the entries, and for

    (netifcon eth* lan_netif lan_packet)
    (netifcon eth*.100 mgmt_netif mgmt_packet)

it stores eth* first, whichever statement is written first.  eth0.100
then gets the label of the eth* interfaces, the second statement never
has an effect, and nothing is said about it.  In the same way eth?* is
stored before eth?? and net* before net*x.

cil_post_netifcon_compare() orders the patterns by the length of the
text before the first wildcard, the longest first.  Patterns that are
equal in that are ordered by their first wildcard, a '?' before a '*',
and then with strcmp().  Neither step looks at the names that a
pattern matches: eth?* comes before eth*.100, and a pattern comes
before every pattern that it is the beginning of.  netif_data_cmp()
has the same order, for "checkpolicy -S" and for the statements that
"checkpolicy -b -C" and "checkpolicy -b -F" write.

In both functions, order such patterns by the number of their literal
characters, the most first, then by the number of '?', the most first,
then by the number of '*', the fewest first, and only then with
strcmp().  Wildcards that follow each other match the same names with
one '*' among them as with several, so they count as one '*' at most.
A pattern that matches nothing but names that another pattern matches
never has fewer literal characters than that one; with as many, it
never has fewer '?', and with as many of both it never has more '*'.
It is therefore stored first.

This also changes the order of patterns of which neither covers the
other, when the text before the first wildcard has the same length:
eth*yz is now stored before eth?x*, and an interface ethaxyz gets the
label of the former where it got the label of the latter.  A policy
without the capability has its entries in the new order as well; names
are compared as they are written there, so the order has no effect.

Not changed: patterns that differ in the length of the text before the
first wildcard keep their order, eth0* stays before eth*.100.
checkpolicy without -S stores the netifcon statements of a policy.conf
in the reverse of the order in which they are written, so there the
last statement that matches an interface decides, also for a
policy.conf written by "checkpolicy -b -F", which has the most specific
patterns first.

Reference: ANT-2026-BE6BH6A6
Fixes: a6506e2624cf ("libsepol: update sort order for netifcon definitions")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/.gitignore                           |   1 +
 libsepol/cil/src/cil_post.c                   |  44 ++++++-
 libsepol/src/kernel_to_common.c               |  44 ++++++-
 libsepol/tests/.gitignore                     |   1 +
 libsepol/tests/Makefile                       |  11 +-
 .../tests/regression/test_netifcon_order.c    | 116 ++++++++++++++++++
 6 files changed, 211 insertions(+), 6 deletions(-)
 create mode 100644 libsepol/tests/regression/test_netifcon_order.c

diff --git a/libsepol/.gitignore b/libsepol/.gitignore
index b962c73ba4d3..228480bc47ca 100644
--- a/libsepol/.gitignore
+++ b/libsepol/.gitignore
@@ -8,3 +8,4 @@ libsepol.map
 tests/regression/test_conditional_count
 tests/regression/test_cil_context_cats
 tests/regression/test_cil_empty_allowx
+tests/regression/test_netifcon_order
diff --git a/libsepol/cil/src/cil_post.c b/libsepol/cil/src/cil_post.c
index a5c6ecd55220..cc43a8fcae71 100644
--- a/libsepol/cil/src/cil_post.c
+++ b/libsepol/cil/src/cil_post.c
@@ -368,6 +368,12 @@ int cil_post_netifcon_compare(const void *a, const void *b)
 	size_t b_len = strlen(b_name);
 	int a_iswildcard = a_stem != a_len;
 	int b_iswildcard = b_stem != b_len;
+	const char *names[2] = { a_name, b_name };
+	size_t literals[2] = { 0, 0 };
+	size_t questions[2] = { 0, 0 };
+	size_t stars[2] = { 0, 0 };
+	const char *p;
+	int i, in_star;
 	int rc;
 
 	/* order non-wildcards first */
@@ -384,11 +390,45 @@ int cil_post_netifcon_compare(const void *a, const void *b)
 	if (rc)
 		return -rc;
 
-	/* order '?' (0x3f) before '*' (0x2A) */
-	rc = spaceship_cmp(a_name[a_stem], b_name[b_stem]);
+	/*
+	 * The first matching entry is used, so a pattern must be ordered
+	 * before every pattern that matches a superset of its names. Such a
+	 * superset never has more literal characters; with as many literal
+	 * characters it never has more '?', and with as many '?' as well it
+	 * never has fewer '*'. Wildcards not separated by a literal character
+	 * match the same names with any number of '*' among them, so count
+	 * at most one '*' per such run.
+	 */
+	for (i = 0; i < 2; i++) {
+		in_star = 0;
+		for (p = names[i]; *p; p++) {
+			if (*p == '?') {
+				questions[i]++;
+			} else if (*p == '*') {
+				stars[i] += !in_star;
+				in_star = 1;
+			} else {
+				literals[i]++;
+				in_star = 0;
+			}
+		}
+	}
+
+	/* order by decreasing number of literal characters */
+	rc = spaceship_cmp(literals[0], literals[1]);
 	if (rc)
 		return -rc;
 
+	/* order by decreasing number of '?' */
+	rc = spaceship_cmp(questions[0], questions[1]);
+	if (rc)
+		return -rc;
+
+	/* order by increasing number of '*' */
+	rc = spaceship_cmp(stars[0], stars[1]);
+	if (rc)
+		return rc;
+
 	/* order alphabetically */
 	return strcmp(a_name, b_name);
 }
diff --git a/libsepol/src/kernel_to_common.c b/libsepol/src/kernel_to_common.c
index f666b488e63c..ac4f04faeb1c 100644
--- a/libsepol/src/kernel_to_common.c
+++ b/libsepol/src/kernel_to_common.c
@@ -512,6 +512,12 @@ static int netif_data_cmp(const void *a, const void *b)
 	size_t b_len = strlen(b_name);
 	int a_iswildcard = a_stem != a_len;
 	int b_iswildcard = b_stem != b_len;
+	const char *names[2] = { a_name, b_name };
+	size_t literals[2] = { 0, 0 };
+	size_t questions[2] = { 0, 0 };
+	size_t stars[2] = { 0, 0 };
+	const char *p;
+	int i, in_star;
 	int rc;
 
 	/* order non-wildcards first */
@@ -528,11 +534,45 @@ static int netif_data_cmp(const void *a, const void *b)
 	if (rc)
 		return -rc;
 
-	/* order '?' (0x3f) before '*' (0x2A) */
-	rc = spaceship_cmp(a_name[a_stem], b_name[b_stem]);
+	/*
+	 * The first matching entry is used, so a pattern must be ordered
+	 * before every pattern that matches a superset of its names. Such a
+	 * superset never has more literal characters; with as many literal
+	 * characters it never has more '?', and with as many '?' as well it
+	 * never has fewer '*'. Wildcards not separated by a literal character
+	 * match the same names with any number of '*' among them, so count
+	 * at most one '*' per such run.
+	 */
+	for (i = 0; i < 2; i++) {
+		in_star = 0;
+		for (p = names[i]; *p; p++) {
+			if (*p == '?') {
+				questions[i]++;
+			} else if (*p == '*') {
+				stars[i] += !in_star;
+				in_star = 1;
+			} else {
+				literals[i]++;
+				in_star = 0;
+			}
+		}
+	}
+
+	/* order by decreasing number of literal characters */
+	rc = spaceship_cmp(literals[0], literals[1]);
+	if (rc)
+		return -rc;
+
+	/* order by decreasing number of '?' */
+	rc = spaceship_cmp(questions[0], questions[1]);
 	if (rc)
 		return -rc;
 
+	/* order by increasing number of '*' */
+	rc = spaceship_cmp(stars[0], stars[1]);
+	if (rc)
+		return rc;
+
 	/* order alphabetically */
 	return strcmp(a_name, b_name);
 }
diff --git a/libsepol/tests/.gitignore b/libsepol/tests/.gitignore
index c2db32eaeda0..19a2323649b4 100644
--- a/libsepol/tests/.gitignore
+++ b/libsepol/tests/.gitignore
@@ -3,3 +3,4 @@ libsepol-tests
 /regression/test_conditional_order
 /regression/test_cil_context_cats
 /regression/test_cil_empty_allowx
+/regression/test_netifcon_order
diff --git a/libsepol/tests/Makefile b/libsepol/tests/Makefile
index f74838b994e4..f389a4aafd10 100644
--- a/libsepol/tests/Makefile
+++ b/libsepol/tests/Makefile
@@ -61,6 +61,7 @@ clean:
 	rm -f regression/test_conditional_order
 	rm -f regression/test_cil_context_cats
 	rm -f regression/test_cil_empty_allowx
+	rm -f regression/test_netifcon_order
 	rm -f $(policies)
 	rm -f policies/test-downgrade/policy.hi policies/test-downgrade/policy.lo
 
@@ -70,7 +71,7 @@ clean:
 #   you should either link runtime to your application or manually preload it with LD_PRELOAD
 #
 # when the source code is built with ASan
-test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx
+test: $(EXE) $(policies) test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
 	$(ENV) -i $(MKDIR) -p policies/test-downgrade
 	../../checkpolicy/checkpolicy -M policies/test-cond/refpolicy-base.conf -o policies/test-downgrade/policy.hi	
 	./$(EXE)
@@ -99,4 +100,10 @@ regression/test_cil_empty_allowx: regression/test_cil_empty_allowx.c $(LIBSEPOL)
 test-cil-empty-allowx: regression/test_cil_empty_allowx
 	./regression/test_cil_empty_allowx
 
-.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx
+regression/test_netifcon_order: regression/test_netifcon_order.c $(LIBSEPOL)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< $(LIBSEPOL)
+
+test-netifcon-order: regression/test_netifcon_order
+	./regression/test_netifcon_order
+
+.PHONY: all policies clean test test-conditional-count test-conditional-order test-cil-context-cats test-cil-empty-allowx test-netifcon-order
diff --git a/libsepol/tests/regression/test_netifcon_order.c b/libsepol/tests/regression/test_netifcon_order.c
new file mode 100644
index 000000000000..d07b65c6d48d
--- /dev/null
+++ b/libsepol/tests/regression/test_netifcon_order.c
@@ -0,0 +1,116 @@
+#include <fnmatch.h>
+#include <stdio.h>
+#include <string.h>
+
+#include <sepol/cil/cil.h>
+#include <sepol/policydb/policydb.h>
+
+/* The general patterns are declared first, the compiler has to reorder. */
+static const char policy_text[] =
+	"(handleunknown deny) (mls false) (policycap netif_wildcard) "
+	"(sid kernel) (sidorder (kernel)) "
+	"(sensitivity s0) (sensitivityorder (s0)) "
+	"(user system_u) (role test_r) (type test_t) "
+	"(userrole system_u test_r) (roletype test_r test_t) "
+	"(userlevel system_u (s0)) (userrange system_u ((s0) (s0))) "
+	"(context test (system_u test_r test_t ((s0) (s0)))) "
+	"(sidcontext kernel test) "
+	"(class netif (ingress egress)) (classorder (netif)) "
+	"(allow test_t self (netif (ingress))) "
+	"(netifcon eth* test test) "
+	"(netifcon eth?* test test) "
+	"(netifcon eth*.100 test test) "
+	"(netifcon eth?? test test) "
+	"(netifcon eth? test test) "
+	"(netifcon eth0 test test) "
+	"(netifcon net* test test) "
+	"(netifcon net*x test test) "
+	"(netifcon net? test test) "
+	"(netifcon netx* test test) ";
+
+/*
+ * The kernel labels an interface with the first netifcon entry that matches
+ * its name, so that entry has to be the most specific of the matching ones.
+ * fnmatch() stands in for the wildcard match ('*' and '?') of the kernel.
+ */
+static int check_first_match(const policydb_t *p, const char *sorted_by,
+			     const char *interface, const char *expected)
+{
+	const ocontext_t *c;
+
+	for (c = p->ocontexts[OCON_NETIF]; c; c = c->next) {
+		if (fnmatch(c->u.name, interface, 0) == 0)
+			break;
+	}
+
+	if (c && strcmp(c->u.name, expected) == 0)
+		return 0;
+
+	fprintf(stderr, "%s: %s is labeled by netifcon %s, expected %s\n",
+		sorted_by, interface, c ? c->u.name : "(none)", expected);
+	return 1;
+}
+
+static int check_order(const policydb_t *p, const char *sorted_by)
+{
+	int failed = 0;
+
+	failed |= check_first_match(p, sorted_by, "eth", "eth*");
+	failed |= check_first_match(p, sorted_by, "eth0", "eth0");
+	failed |= check_first_match(p, sorted_by, "eth1", "eth?");
+	failed |= check_first_match(p, sorted_by, "eth12", "eth??");
+	failed |= check_first_match(p, sorted_by, "eth123", "eth?*");
+	failed |= check_first_match(p, sorted_by, "eth0.100", "eth*.100");
+	failed |= check_first_match(p, sorted_by, "eth12.100", "eth*.100");
+	failed |= check_first_match(p, sorted_by, "net", "net*");
+	failed |= check_first_match(p, sorted_by, "net0", "net?");
+	failed |= check_first_match(p, sorted_by, "net0x", "net*x");
+	failed |= check_first_match(p, sorted_by, "netx", "netx*");
+	failed |= check_first_match(p, sorted_by, "netx0", "netx*");
+
+	return failed;
+}
+
+int main(void)
+{
+	cil_db_t *db;
+	sepol_policydb_t *policy;
+	ocontext_t *c, *next, *reversed = NULL;
+	int rc, failed;
+
+	cil_db_init(&db);
+	rc = cil_add_file(db, "test.cil", policy_text, strlen(policy_text));
+	if (rc == 0)
+		rc = cil_compile(db);
+	if (rc == 0)
+		rc = cil_build_policydb(db, &policy);
+	if (rc) {
+		fprintf(stderr, "failed to compile the test policy\n");
+		return 1;
+	}
+
+	/* cil_post_netifcon_compare() */
+	failed = check_order(&policy->p, "cil_compile");
+
+	/* netif_data_cmp(), starting from the opposite order */
+	for (c = policy->p.ocontexts[OCON_NETIF]; c; c = next) {
+		next = c->next;
+		c->next = reversed;
+		reversed = c;
+	}
+	policy->p.ocontexts[OCON_NETIF] = reversed;
+	if (policydb_sort_ocontexts(&policy->p)) {
+		fprintf(stderr, "failed to sort the object contexts\n");
+		return 1;
+	}
+	failed |= check_order(&policy->p, "policydb_sort_ocontexts");
+
+	sepol_policydb_free(policy);
+	cil_db_destroy(&db);
+
+	if (failed)
+		return 1;
+
+	puts("netifcon order: the most specific pattern matches first");
+	return 0;
+}
-- 
2.56.1

