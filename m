Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492084;
	b=yUjK52XKB91H+cLJb/WMVOO+7d2mPqt1BctUt5CN7nsp3UykMiF/JIxLWVkX/iUfy1hM
	 pNiM24kuJKDodAF7mASMEipJS2tcfxHqv/AykXzzJQJag+J8RAsmM5MwK8YFDgao1493V
	 Z4/5JHnNsZEYtJUCIVgfyzu/6Wv47b0M2UgCR43N6qSdcDFfnpoc/cLn/+P9huJiz+jyu
	 nX5fG5VvrLOeoNllufRD1lESkCM9FA2H1Lu8EnDZi1ccEhh0VabDBBUMgdAKx2nER2m5n
	 sQxD7GAfsWPyKl1fhvUKSHUJbq9/xawjXI/YxkmxhfquCJoRelNBg/8FrJT/jVNVjtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YkXscul6J65QuBQXw4SLIVVb2Ow+rmMI1SX7QW3DOs0=;
	b=G9fT7L4ZxYqUDKzjoq0V0tjQ+X4mXylthBA7tlrSrtLMaMzaI+3UK3lnQHa/20Yc9mkt
	 n1wCDFBg0Sp/JvI+sxQVYLQJmcpQfoILa/sO0GTb7geyAfFklI9LnFHus9EjWom/tXvUj
	 jdRqkZhSQ9oUlHRWhrWLfJdCzAmCbwaSHnIacqduL3EpcwsK7lH98Ch8w4YbftLQdl/Xz
	 UhU96HIztpdYc4H1qEOdbXI0ZQf70Mx2w21Lt7cNzdMvRr0EFAHYkhIljlGlqku/ogU3u
	 PVBeIThJn5AcGe1UnCZTABUD/elXPQXUa65GW978A105u5o1sSwJi3tLqHgTLnUoqrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZbDtiUQ;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD0A606A69D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAD0A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EZbDtiUQ
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5603d476bc8so64033951cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492083; x=1799096883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkXscul6J65QuBQXw4SLIVVb2Ow+rmMI1SX7QW3DOs0=;
        b=EZbDtiUQl3Kl/TFTFXNsxFQw8j6tTezGmCXYNWmgLj5MP8QdEkAhhPDT/M1g1KA3Ts
         NBg5Z4erF/TNrc2i6b16zeqDmEp/NZBvwYoPbXArMRS7lnh73K3hXnnEt7ZUkQw80veT
         fFkaMag78dtYTBCumBfCCWAWvG9CPQ50j+kXjsq2qwsSLkCf2icwNhtpmUI8OgvIJLcx
         HmOi0QXHR+0WusPhTuFiabAqulRKUn3C6WWsKMB/CrVquGp8W+JcWlgBMUWtsCl0FGtH
         sDtEqgMS1ap77JvispV9h1B4JQcQVTmW2cuaGmmNITi1PKjZKqMozOUiBmTB3ySo8iol
         EWOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492083; x=1799096883;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkXscul6J65QuBQXw4SLIVVb2Ow+rmMI1SX7QW3DOs0=;
        b=HPDsZ/P207LSMSEn3K7w9LBwyHTb2n8ipQ/HCc99lRAU4Es5EK32S0wwJHJ55IDkQV
         g1IqPga89QeigMApMsKGtBi6W8rMTCnwiSsHnmG6zjW5TD+N5JtiN47/QVm7RRC2hG0f
         IV1IwgkWLhZmoiEs8MlBjzrOaHknMK2DEF+forlaHgGqH4yRuQAXVS8g0qRuXcs5QHzt
         6zvXQeRHaBDZEa1mfKyryYu4ptXYaDVJcxJg0S93O3PZrVUSVcsat9f5XLaI7PCQGCax
         XDwiIRiI/7m3yAEI3Ui8pgSe5ChtTfBpq/hM8DFuvTXNuzyw0Jd6wOz7+KPDDOTkQQKD
         h8WQ==
X-Gm-Message-State: AB4q+uFn8WqF19ocMyJ+DkP0nxsjZ2Dtk6Z/DbRLmFUdZoZfm9LJ/WFI
	OspL3IxZKNtzSJKAFnXzYyEQoIET76MYny4rZ/mI1EFwc5yYsel04z3bRlBxoSFG
X-Gm-Gg: AZFdTZeRRNHTVWDDh4DZq1sW+ewYba7rF1juqUOIJsC2Nc55r1ILcK2UI8+uv6aIuvH
	6/XwAELPgv4zYgKbL6zhSyyPB7J4XxsuhIm3yiGMmZa3X7Badq4iMpw99V7WeH8OnD4Dyo6W/5U
	2cI9yLBrLLGA73FzOSgmeRcYg5iV/PDDERfG2bIQgSG2myICzHWuXG5H0VJqmsHJuKC1X0Z6FaY
	1reGXGBLEgzu1XLsmjJfyumYkEpGE5N9vd+LHKl3Eda92C+hAVgtnrs/R9+eDTyuv2ShqWrawYF
	tGx+SgOvjWAojVBcvihO7FnEVT9ODfSSLxV6ZR+xR0yEJ3cvW3zTOoIy7dJqpREDl6Q1z1Wsnk3
	lBF/Kqvsl9zaJOur29lzPQ1kz41STcoV5RaFPF3sAG8MA2zO7PsB5YWrIV5+9E9NN1wlRvD9zXT
	ukf7p48FARNAJaj3agKkHTIhcN4VolnFol4jX8Wv1xqS/uq4k/XtqBJqVlrHKCnHij5hyntoZFh
	GjZCZh174ufIZoSyTNAAxaVj/d/07bF8lpT+4+pxdp1j0wBAhQ16h7ki0WKvVNWmy6D75wZdiK3
	gTuTgoF4xb3pSvoigRE5VVL2E7qPSetLkyHmkqMiYzdDj3GDEo94KVmvxyCISeKgM22m3ewpNtS
	0Z09ZV6l4pbMXbsaW9bUMTgFJDwckRe8xTW/a/7sDJMT/MZ63k9tT6cRKf4sAqyY7jWMobmcCME
	nKNtBt0pfU8aqQuwPOLEghriGV3dNdIq1gQ0h9G2aEbzmjn/OAQ26XNuVjRi++bvyNOaOk
X-Received: by 2002:a05:620a:6544:b0:949:72f0:cc12 with SMTP id af79cd13be357-9562d184914mr3001669485a.64.1798492082653;
        Mon, 28 Dec 2026 13:08:02 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:02 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 090/423] libselinux: selabel_cmp: compare rule order across directory levels
Date: Mon, 28 Dec 2026 16:00:41 -0500
Message-ID: <20261228210648.3758819-90-stephen.smalley.work@gmail.com>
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

selabel_cmp() calls two file context files equal that give different
labels.  With

    /srv/www/.*       system_u:object_r:httpd_sys_content_t:s0
    /srv/www/keys/.*  system_u:object_r:cert_t:s0

in one file and the same two lines in the other order in a second
file, /srv/www/keys/tls.key is cert_t for the first file and
httpd_sys_content_t for the second, and selabel_compare reports

    spec www_then_keys is equal to spec keys_then_www

The two rules are in different nodes of the spec tree, the second in
a child of the first.  A lookup takes the match of the child node
unless an ancestor has a match that comes later in the input, while
spec_node_cmp() only compares the order of the regular expressions
inside one node.

After that comparison, pair every regular expression of the smaller
tree with one of the other tree, such that each pair has the same
precedence over the pairs in the nodes above it, and return
SELABEL_INCOMPARABLE when there is no such pairing.  The result can
only change to SELABEL_INCOMPARABLE, also when the memory for the
check cannot be allocated.

Fixes: 08e0a3489b58 ("libselinux: restore previous regex spec ordering")
Reference: ANT-2026-OP8V40TC
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/label_file.c           | 163 +++++++++++++++-
 libselinux/tests/.gitignore           |   1 +
 libselinux/tests/Makefile             |   6 +
 libselinux/tests/test_compare_order.c | 256 ++++++++++++++++++++++++++
 4 files changed, 425 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_compare_order.c

diff --git a/libselinux/src/label_file.c b/libselinux/src/label_file.c
index ee1d38e6fdc6..e6ad25523356 100644
--- a/libselinux/src/label_file.c
+++ b/libselinux/src/label_file.c
@@ -3470,10 +3470,162 @@ static enum selabel_cmp_result spec_node_cmp(const struct spec_node *node1,
 	return result;
 }
 
+/* Maps the regex specs of one node onto those of its counterpart node */
+struct rspec_pairing {
+	const struct spec_node *sub, *super;
+	const struct rspec_pairing *parent;
+	/* per regex spec of sub: smallest index in super still eligible */
+	uint32_t *peers;
+};
+
+static size_t rspec_count(const struct spec_node *node)
+{
+	size_t num = node->regex_specs_num;
+
+	for (uint32_t i = 0; i < node->children_num; i++)
+		num += rspec_count(&node->children[i]);
+
+	return num;
+}
+
+/*
+ * Count the leading regex specs of an ancestor node that the backward scan of
+ * lookup_check_node() never reaches after rspec matched in a descendant.
+ */
+static uint32_t rspec_overridden_num(const struct spec_node *ancestor,
+				     const struct regex_spec *rspec)
+{
+	uint32_t i;
+
+	for (i = ancestor->regex_specs_num; i > 0; i--) {
+		const struct regex_spec *other = &ancestor->regex_specs[i - 1];
+
+		if (other->inputno < rspec->inputno ||
+		    (other->inputno == rspec->inputno &&
+		     other->lineno < rspec->lineno))
+			break;
+	}
+
+	return i;
+}
+
+/*
+ * Require rspec2 to override the peer of each ancestor spec that rspec1
+ * overrides; peers of specs it must not override are moved up past its reach.
+ */
+static bool rspec_order_match(const struct rspec_pairing *ancestor,
+			      const struct regex_spec *rspec1,
+			      const struct regex_spec *rspec2, bool *advanced)
+{
+	for (; ancestor; ancestor = ancestor->parent) {
+		uint32_t num1 = rspec_overridden_num(ancestor->sub, rspec1);
+		uint32_t num2 = rspec_overridden_num(ancestor->super, rspec2);
+
+		if (num1 > 0 && ancestor->peers[num1 - 1] >= num2)
+			return false;
+
+		if (num1 < ancestor->sub->regex_specs_num &&
+		    ancestor->peers[num1] < num2) {
+			ancestor->peers[num1] = num2;
+			*advanced = true;
+		}
+	}
+
+	return true;
+}
+
+static bool spec_node_pair(const struct spec_node *sub,
+			   const struct spec_node *super,
+			   const struct rspec_pairing *parent, uint32_t **peers,
+			   bool *advanced)
+{
+	const struct rspec_pairing pairing = { sub, super, parent, *peers };
+
+	*peers += sub->regex_specs_num;
+
+	for (uint32_t i = 0, j = 0; i < sub->regex_specs_num; i++, j++) {
+		const struct regex_spec *rspec1 = &sub->regex_specs[i];
+
+		if (j < pairing.peers[i])
+			j = pairing.peers[i];
+
+		for (; j < super->regex_specs_num; j++) {
+			const struct regex_spec *rspec2 =
+				&super->regex_specs[j];
+
+			if (rspec1->file_kind == rspec2->file_kind &&
+			    strcmp(rspec1->regex_str, rspec2->regex_str) == 0 &&
+			    rspec_order_match(parent, rspec1, rspec2, advanced))
+				break;
+		}
+
+		if (j >= super->regex_specs_num) {
+			selinux_log(
+				SELINUX_INFO,
+				"selabel_cmp: mismatch regex order in stem %s entry %u: (%s, %s, %s)\n",
+				fmt_stem(sub->stem), i, rspec1->regex_str,
+				file_kind_to_string(rspec1->file_kind),
+				rspec1->lr.ctx_raw);
+			return false;
+		}
+
+		pairing.peers[i] = j;
+	}
+
+	for (uint32_t i = 0, j = 0; i < sub->children_num; i++, j++) {
+		const struct spec_node *child = &sub->children[i];
+
+		/* spec_node_cmp() has found every child of sub in super */
+		while (strcmp(child->stem, super->children[j].stem) != 0)
+			j++;
+
+		if (!spec_node_pair(child, &super->children[j], &pairing, peers,
+				    advanced))
+			return false;
+	}
+
+	return true;
+}
+
+/*
+ * lookup_check_node() picks between the regex matches of a node and of its
+ * ancestors by input position. Verify that every regex spec of the tree sub
+ * has a single peer in the tree super which keeps that precedence. A repeated
+ * entry may prove to be the wrong peer of an ancestor spec only once a
+ * descendant is visited, hence repeat the walk until no peer moves anymore.
+ */
+static bool spec_tree_order_contained(const struct spec_node *sub,
+				      const struct spec_node *super)
+{
+	size_t num = rspec_count(sub);
+	uint32_t *peers;
+	bool contained, advanced;
+
+	if (num == 0)
+		return true;
+
+	peers = calloc(num, sizeof(*peers));
+	if (!peers) {
+		selinux_log(SELINUX_ERROR, "selabel_cmp: Out of memory\n");
+		return false;
+	}
+
+	do {
+		uint32_t *next = peers;
+
+		advanced = false;
+		contained = spec_node_pair(sub, super, NULL, &next, &advanced);
+	} while (contained && advanced);
+
+	free(peers);
+	return contained;
+}
+
 FUZZ_EXTERN enum selabel_cmp_result cmp(const struct selabel_handle *h1,
 					const struct selabel_handle *h2)
 {
 	const struct saved_data *data1, *data2;
+	enum selabel_cmp_result result;
 
 	/* Ensured by selabel_cmp() */
 	assert(h1->backend == SELABEL_CTX_FILE &&
@@ -3487,7 +3639,16 @@ FUZZ_EXTERN enum selabel_cmp_result cmp(const struct selabel_handle *h1,
 	if (data2->num_specs == 0)
 		return SELABEL_SUPERSET;
 
-	return spec_node_cmp(data1->root, data2->root);
+	result = spec_node_cmp(data1->root, data2->root);
+	if (result == SELABEL_INCOMPARABLE)
+		return result;
+
+	if (result == SELABEL_SUPERSET ?
+		    !spec_tree_order_contained(data2->root, data1->root) :
+		    !spec_tree_order_contained(data1->root, data2->root))
+		return SELABEL_INCOMPARABLE;
+
+	return result;
 }
 
 int selabel_file_init(struct selabel_handle *rec,
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 59ffd90823d8..f5b4e8bc7b5c 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -44,3 +44,4 @@ test-restorecon-digest
 /test-digest-none
 /test-digest-rule-order
 /test-restorecon-foreign-proc
+/test-compare-order
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index f4bdbe379b27..eb7132b75219 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -74,6 +74,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-digest-none
 	./test-digest-rule-order
 	./test-restorecon-foreign-proc
+	./test-compare-order ../utils/sefcontext_compile
 
 clean:
 	rm -f test-context-level
@@ -111,6 +112,7 @@ clean:
 	rm -f test-digest-none
 	rm -f test-digest-rule-order
 	rm -f test-restorecon-foreign-proc
+	rm -f test-compare-order
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
@@ -246,3 +248,7 @@ test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 test: test-restorecon-foreign-proc
 test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS) statfs statfs64) $(PCRE_LDLIBS) -ldl -pthread
+
+test: test-compare-order
+test-compare-order: test_compare_order.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_compare_order.c b/libselinux/tests/test_compare_order.c
new file mode 100644
index 000000000000..ab28242e3f8f
--- /dev/null
+++ b/libselinux/tests/test_compare_order.c
@@ -0,0 +1,256 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdbool.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/label.h>
+#include "label_file.h"
+
+/* One regex line each: for the root, a chain of nodes and a sibling node. */
+#define ROOT "/.* system_u:object_r:default_t:s0\n"
+#define SRV "/srv/.* system_u:object_r:var_t:s0\n"
+#define WWW "/srv/www/.* system_u:object_r:httpd_sys_content_t:s0\n"
+#define WWW_DIR "/srv/www/.* -d system_u:object_r:httpd_sys_content_t:s0\n"
+#define WWW_K "/srv/www/k.* system_u:object_r:cert_t:s0\n"
+#define WWW_LOG "/srv/www/log.* system_u:object_r:httpd_log_t:s0\n"
+#define KEYS "/srv/www/keys/.* system_u:object_r:cert_t:s0\n"
+#define KEYS_PUB "/srv/www/keys/pub.* system_u:object_r:usr_t:s0\n"
+#define FTP "/srv/ftp/.* system_u:object_r:public_content_t:s0\n"
+#define LITERAL "/srv/www/keys/README system_u:object_r:usr_t:s0\n"
+
+struct config {
+	const char *base, *local;
+	/* Give one entry another line number, as a compiled file may do. */
+	uint32_t old_lineno, new_lineno;
+};
+
+#define BASE(b) { b, NULL, 0, 0 }
+#define LOCAL(b, l) { b, l, 0, 0 }
+#define MOVED(b, old, new) { b, NULL, old, new }
+
+static const struct {
+	struct config first, second;
+	enum selabel_cmp_result expected;
+} tests[] = {
+	/* A node against its parent */
+	{ BASE(WWW KEYS), BASE(WWW KEYS), SELABEL_EQUAL },
+	{ BASE(WWW KEYS), BASE(KEYS WWW), SELABEL_INCOMPARABLE },
+	{ BASE(WWW KEYS WWW_K), BASE(WWW WWW_K KEYS), SELABEL_INCOMPARABLE },
+	{ BASE(KEYS WWW KEYS_PUB), BASE(KEYS KEYS_PUB WWW),
+	  SELABEL_INCOMPARABLE },
+	{ BASE(WWW_DIR KEYS WWW), BASE(KEYS WWW), SELABEL_SUPERSET },
+	{ BASE(WWW_DIR KEYS WWW), BASE(WWW KEYS), SELABEL_INCOMPARABLE },
+	/* A node against ancestors further up */
+	{ BASE(SRV KEYS), BASE(KEYS SRV), SELABEL_INCOMPARABLE },
+	{ BASE(ROOT KEYS), BASE(KEYS ROOT), SELABEL_INCOMPARABLE },
+	/* Entries of the same node */
+	{ BASE(WWW WWW_K), BASE(WWW_K WWW), SELABEL_INCOMPARABLE },
+	/* Siblings, literals and comments do not affect any lookup */
+	{ BASE(SRV WWW FTP), BASE(SRV FTP WWW), SELABEL_EQUAL },
+	{ BASE(LITERAL WWW), BASE(WWW LITERAL), SELABEL_EQUAL },
+	{ BASE(WWW KEYS), BASE("#\n" WWW "#\n#\n" KEYS), SELABEL_EQUAL },
+	/* Extra entries on one side */
+	{ BASE(WWW KEYS), BASE(ROOT WWW WWW_K KEYS SRV), SELABEL_SUBSET },
+	{ BASE(WWW KEYS), BASE(KEYS WWW FTP), SELABEL_INCOMPARABLE },
+	{ BASE(WWW KEYS), BASE(KEYS WWW_K WWW), SELABEL_INCOMPARABLE },
+	{ BASE(WWW KEYS), BASE(KEYS_PUB KEYS WWW), SELABEL_INCOMPARABLE },
+	{ BASE(WWW KEYS), BASE(KEYS WWW LITERAL), SELABEL_INCOMPARABLE },
+	/* Entries spread over two inputs */
+	{ BASE(WWW KEYS), LOCAL("#\n" WWW, KEYS), SELABEL_EQUAL },
+	{ BASE(WWW KEYS), LOCAL("#\n" KEYS, WWW), SELABEL_INCOMPARABLE },
+	{ LOCAL(WWW, KEYS), LOCAL(KEYS, WWW), SELABEL_INCOMPARABLE },
+	/* The second input repeats entries of the first */
+	{ BASE(WWW KEYS), LOCAL(WWW KEYS, WWW), SELABEL_SUBSET },
+	{ BASE(KEYS WWW), LOCAL(WWW KEYS, WWW), SELABEL_SUBSET },
+	{ BASE(WWW KEYS), LOCAL(KEYS WWW, KEYS), SELABEL_SUBSET },
+	{ BASE(WWW KEYS), LOCAL(KEYS WWW, WWW KEYS), SELABEL_SUBSET },
+	{ LOCAL(WWW KEYS, WWW), LOCAL(WWW, WWW KEYS), SELABEL_INCOMPARABLE },
+	{ LOCAL(KEYS WWW, KEYS), LOCAL(KEYS, KEYS WWW), SELABEL_INCOMPARABLE },
+	{ BASE(KEYS WWW SRV), LOCAL(SRV WWW KEYS, WWW SRV), SELABEL_SUBSET },
+	{ BASE(WWW SRV FTP), LOCAL(SRV WWW FTP, SRV FTP), SELABEL_SUBSET },
+	/* No single copy of the repeated entry suits all related entries */
+	{ BASE(ROOT SRV FTP), LOCAL(SRV ROOT FTP, SRV), SELABEL_INCOMPARABLE },
+	{ BASE(WWW SRV FTP), LOCAL(SRV WWW FTP, SRV), SELABEL_INCOMPARABLE },
+	{ BASE(WWW ROOT WWW_K), LOCAL(ROOT WWW WWW_K, ROOT),
+	  SELABEL_INCOMPARABLE },
+	{ BASE(KEYS WWW SRV), LOCAL(WWW KEYS SRV, WWW), SELABEL_INCOMPARABLE },
+	/* Descending line numbers in the parent node */
+	{ BASE(KEYS WWW_LOG WWW), MOVED("#\n" KEYS WWW_LOG WWW, 4, 1),
+	  SELABEL_INCOMPARABLE },
+	{ BASE(WWW_LOG WWW KEYS), MOVED("#\n" KEYS WWW_LOG WWW, 4, 1),
+	  SELABEL_EQUAL },
+	{ BASE(KEYS WWW), MOVED("#\n" KEYS WWW WWW_LOG, 4, 1),
+	  SELABEL_INCOMPARABLE },
+	{ BASE(WWW KEYS), MOVED("#\n" KEYS WWW WWW_LOG, 4, 1), SELABEL_SUBSET },
+	/* Descending line numbers in the child node */
+	{ BASE(WWW KEYS KEYS_PUB), MOVED("#\n" WWW KEYS KEYS_PUB, 4, 1),
+	  SELABEL_INCOMPARABLE },
+	{ BASE(KEYS KEYS_PUB WWW), MOVED(KEYS KEYS_PUB WWW, 1, 4),
+	  SELABEL_INCOMPARABLE },
+	/* On equal line numbers the ancestor takes precedence */
+	{ BASE(WWW KEYS), MOVED(WWW KEYS, 2, 1), SELABEL_INCOMPARABLE },
+	{ BASE(KEYS WWW), MOVED(WWW KEYS, 2, 1), SELABEL_EQUAL },
+};
+
+static const char *compiler;
+static bool fail_calloc;
+
+void *__real_calloc(size_t nmemb, size_t size);
+void *__wrap_calloc(size_t nmemb, size_t size);
+
+void *__wrap_calloc(size_t nmemb, size_t size)
+{
+	if (fail_calloc) {
+		errno = ENOMEM;
+		return NULL;
+	}
+	return __real_calloc(nmemb, size);
+}
+
+static void put(const char *path, const char *text, unsigned int binary)
+{
+	FILE *fp = fopen(path, "we");
+	assert(fp && fputs(text, fp) >= 0 && fclose(fp) == 0);
+	if (binary) {
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			execl(compiler, compiler, path, (char *)NULL);
+			_exit(127);
+		}
+		int status;
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+		/* Without the text only the compiled file can be loaded. */
+		assert(unlink(path) == 0);
+	}
+}
+
+static unsigned int renumber(struct spec_node *node, uint32_t old_lineno,
+			     uint32_t new_lineno)
+{
+	unsigned int found = 0;
+
+	for (uint32_t i = 0; i < node->regex_specs_num; i++) {
+		if (node->regex_specs[i].lineno == old_lineno) {
+			node->regex_specs[i].lineno = new_lineno;
+			found++;
+		}
+	}
+	for (uint32_t i = 0; i < node->children_num; i++)
+		found += renumber(&node->children[i], old_lineno, new_lineno);
+	return found;
+}
+
+static struct selabel_handle *load(const char *dir, const struct config *config,
+				   unsigned int binary)
+{
+	static const char *const suffixes[] = { "", ".bin", ".local",
+						".local.bin" };
+	char base[256], path[sizeof(base) + sizeof(".local.bin")];
+	struct selinux_opt opt = { SELABEL_OPT_PATH, base };
+	struct selabel_handle *h;
+
+	snprintf(base, sizeof(base), "%s/contexts", dir);
+	put(base, config->base, binary);
+	if (config->local) {
+		snprintf(path, sizeof(path), "%s.local", base);
+		put(path, config->local, binary);
+	}
+
+	h = selabel_open(SELABEL_CTX_FILE, &opt, 1);
+	assert(h);
+	if (config->old_lineno) {
+		struct saved_data *data = h->data;
+		assert(renumber(data->root, config->old_lineno,
+				config->new_lineno) == 1);
+	}
+
+	for (size_t i = 0; i < sizeof(suffixes) / sizeof(suffixes[0]); i++) {
+		snprintf(path, sizeof(path), "%s%s", base, suffixes[i]);
+		assert(unlink(path) == 0 || errno == ENOENT);
+	}
+	return h;
+}
+
+static void same_labels(struct selabel_handle *h1, struct selabel_handle *h2)
+{
+	static const char *const keys[] = { "/srv/www/log",
+					    "/srv/www/keys/tls.key",
+					    "/srv/www/keys/pub.key" };
+
+	for (size_t i = 0; i < sizeof(keys) / sizeof(keys[0]); i++) {
+		char *con1 = NULL, *con2 = NULL;
+		assert(selabel_lookup_raw(h1, &con1, keys[i], S_IFREG) == 0);
+		assert(selabel_lookup_raw(h2, &con2, keys[i], S_IFREG) == 0);
+		assert(!strcmp(con1, con2));
+		freecon(con1);
+		freecon(con2);
+	}
+}
+
+static enum selabel_cmp_result swapped(enum selabel_cmp_result result)
+{
+	if (result == SELABEL_SUBSET)
+		return SELABEL_SUPERSET;
+	if (result == SELABEL_SUPERSET)
+		return SELABEL_SUBSET;
+	return result;
+}
+
+static int quiet(int type, const char *fmt, ...)
+{
+	(void)type;
+	(void)fmt;
+	return 0;
+}
+
+int main(int argc, char **argv)
+{
+	char dir[] = "/tmp/selinux-compare-order-XXXXXX";
+	union selinux_callback cb = { .func_log = quiet };
+	unsigned int cases = 0;
+
+	assert(argc == 2);
+	compiler = argv[1];
+	assert(mkdtemp(dir));
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	for (size_t i = 0; i < sizeof(tests) / sizeof(tests[0]); i++) {
+		/* Bit 0: compile the first input, bit 1: the second */
+		for (unsigned int binary = 0; binary < 4; binary++) {
+			struct selabel_handle *h1 =
+				load(dir, &tests[i].first, binary & 1);
+			struct selabel_handle *h2 =
+				load(dir, &tests[i].second, binary & 2);
+
+			assert(selabel_cmp(h1, h1) == SELABEL_EQUAL);
+			assert(selabel_cmp(h2, h2) == SELABEL_EQUAL);
+			assert(selabel_cmp(h1, h2) == tests[i].expected);
+			assert(selabel_cmp(h2, h1) ==
+			       swapped(tests[i].expected));
+			if (tests[i].expected == SELABEL_EQUAL)
+				same_labels(h1, h2);
+
+			/* An order that cannot be checked is not accepted. */
+			fail_calloc = true;
+			assert(selabel_cmp(h1, h2) == SELABEL_INCOMPARABLE);
+			fail_calloc = false;
+
+			selabel_close(h2);
+			selabel_close(h1);
+			cases++;
+		}
+	}
+
+	assert(rmdir(dir) == 0);
+	printf("compare-order: %u cases passed\n", cases);
+	return 0;
+}
-- 
2.56.1

