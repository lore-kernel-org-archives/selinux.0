Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757996;
	b=mr/ug6wpXUdkwLzNyV1mE91Olt0YZOhKeMKm7DSsN9voVeXU/AvQW5HgdK592LdYZRhH
	 9n6rrsOexReng5uicCyzMok4G/XYYdAw06+6blZ84X6c7o4A3bAWwetO/KCsBUD6ha+PX
	 n+gVcn+12p/CXv29c7CVxkiHzb4ys+NQVIsmA7K13kNs2wLJtn8Pmaf1kwTqjRAehcqPu
	 wZL+nOKX8unkbitUKpqonDyxx2rgA5pTrVEPEWESr2Je+mPnHPOVzNAsRL3KEnAFoYRXa
	 LB+WbEcY5hS+L0+lxr3bL7UW4NmVApqB3uge9JLOekHLS209RbL5FQAQbNvCrewBFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y+Uw1ZCCBVl9YKZ/HN2w8uagNTObQC3RCkKRWwHVONs=;
	b=3VaRVhiOmCpAgmpq6sqYWflOLfCU1qUAqZi5pyxM0L36ITbq2voP8H5eovYBlnxLaGYE
	 pOO7t1xeJt4oxFDEiLBsTjflMALf9HDhFfdoWfPB4EhNiwD8bW1n/tpvBx7WchtO5BfJT
	 QO1yBwL+QhnucqBhSUO1Kj6+M3icYUzQAWfPIwH1IeWi4FXscLRiuotpwqPOobVTxYS4+
	 pS1rDBZvjjQm93Vvmj8oOhzzZyWWGXz0wfDDJ7ZEfrxBa0Is/SQmevVJ1TVcuerI+4X6x
	 W5nxIe/sqSYp+S8u4U2YkMrcylKQALdpUtfRWv/PiSQf9slr+FMLlPUDqluGoFEP4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Didtmc3N;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0D4606A33E
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0D4606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Didtmc3N
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94a7badcc59so20331785a.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757995; x=1797362795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+Uw1ZCCBVl9YKZ/HN2w8uagNTObQC3RCkKRWwHVONs=;
        b=Didtmc3Nq3zO42PMfRRsGSQn72lrUpnqjVzbmnf6PTgVg5Ef0Qe1TzMFFOGHneofjM
         2HQK/PVOoAbxd0jOZ4HCArwxpoLJvb6UiYht5uV5lAoKjRq3x9fMQJzPxO0D4o/xCEaL
         f6Wlw8O/dUmKRC32o6rRYpjmQo/3/qQO/J1tLt/bNhKMKZw8B9rMCgIVzOW6llWWMGOE
         GdT6cXopqRxeQc22N79DbppNe6o9M0O/z/SyMtEQSAQkDM6YsC4utN0NBgUDU6rXdkmH
         w20efFa9dlTlwBmCYwpgtV4cGcZKg8Mct+A0uPy+g2WhTOqNK7ilKvTMEcxZcEljmmZk
         DbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757995; x=1797362795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+Uw1ZCCBVl9YKZ/HN2w8uagNTObQC3RCkKRWwHVONs=;
        b=kjOwjmQwTQrpB1VqnpVv3akI4aHVD27hCt1xlp7tSQSCW+tLc75VXSngEVVfe8Ry1j
         /9lMD3zDjyqlM9F2NEDq6xfG/xpc+3JpIh3l/YvIZd/3Z7pZ20ghVuCtWgScmmReQC64
         mYIt+P8eng2AHToS0ThlQRApeOCC+wM36DwRNsvOucTcpa+nx8UGTXQ8P+U4Ub+DkCgU
         nUaq9+CJQZ1XHXg8t0O5bl1N6XqTShlzl3I1pK/NOfrTMi24o0zEypBI2IZOZb06Komk
         rx1ED2skFndWzw5qjfq30b/gH3BzR7NuRJMXzH5Hw4BVTbUEGQF0+D6UKVWqjgvA3s1V
         QSKg==
X-Gm-Message-State: APuU4Z+V3ZJVRaVxCEKM4PMYwvYYWiYb0smfSVXYWqSSDtf7gGiays/C
	keHTtvbw2QH7/QzHi1GrQfh3VN850INPcbTJOXOl5efZjop3VfY5ssL7OSZOJbBc
X-Gm-Gg: AZFdTZerU4GzZw+t7RSqHWWX89Nsv2pmmK7MVB2MChK8jCnC2AFaPnUmxXa65oCLrTx
	Ozj8t71Ow9TLgi/HN5QO2j+uwsMQhzWXGYi019HCU58YjiDXEbcXkLk7D82OivPsdxMTQIQcy9Z
	8tiI3qCYWRNeOK/b/meoWvnUppWLLa6v5j8wjutvlHhCVA4s/FqT5B/SzSfk6W1ji9cI01WQebT
	Rgv9Vbr4QGmsydUarYzRFCS+z65R/mMuphFRA1LXJTJCUQPA6EGs6P1JFlDNOi8V2ILhyg43s2G
	0/t15GCJmlxKHbDp0TvyrqvZ2VB/QqKrE/e9sqU/NGgIUQQgBq8ZD73+8weSpyhp8sCdvkkhykq
	rsTz6XGJXKp3OhZUTg0wA6m2fGxq4lTgdLUMcjV6Nf1mZf3dJaxx/W7MuWteQ1vHrU/ma5l5C/K
	X+NxAek4jxlL0wKWpd2NwdHzs5+kIX7Y+h54JFklxTVpwdBsdPLiO5gcKwMicJFiKWgOrDGD2ot
	OEzRgchwB0ItjwaC5y0E4hwYK6Y0JVdymuBRHLKdZPUmz9RnU9XedMd1B5Zc68XSw4bdpLxGVXX
	YLOcMHcUFsri3foRANVCrOPg/KWYIgxcbAYcdoOROfA8/aEgFZUsecGHuYzEuNPXIFqOFpqRFQH
	SKmMRkBJx3hYqRL+KwcJ0H13tK/g1F0WsTw6HveflJY7/IRO6A6Ds6ziR8UG2EBm3tSoFJGA+Wy
	uM645YBpCtTXOpHG/pfFlBF+nEwfK6JvRMPwS6C3gbqkUI0A==
X-Received: by 2002:a05:620a:298a:b0:93c:6e1d:96af with SMTP id af79cd13be357-94ac2e9b225mr103363585a.49.1796757994966;
        Tue, 08 Dec 2026 11:26:34 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm1249035785a.33.2026.12.08.11.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:26:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	joe@nall.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/3] mcstrans: cache computed translations only in the requested direction
Date: Tue,  8 Dec 2026 14:26:16 -0500
Message-ID: <20261208192616.31055-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
References: <20261208192616.31055-1-stephen.smalley.work@gmail.com>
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

Keep configured aliases bidirectional. Store computed translations
only in the table queried.

Reference: ANT-2026-MZWYGQZ1
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstrans.c | 216 ++++++++++++++--------------------------
 1 file changed, 73 insertions(+), 143 deletions(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 8497cb52..6f4f97c7 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -55,14 +55,9 @@
 static unsigned int maxbit = 0;
 
 /* Define data structures */
-typedef struct context_map {
-	char *raw;
-	char *trans;
-} context_map_t;
-
 typedef struct context_map_node {
 	char *key;
-	context_map_t *map;
+	char *value;
 	struct context_map_node *next;
 } context_map_node_t;
 
@@ -154,23 +149,38 @@ static unsigned int hash(const char *str)
 	return hash;
 }
 
-static int add_to_hashtable(context_map_node_t **table, char *key,
-			    context_map_t *map)
+static context_map_node_t *new_cache_node(const char *key, const char *value)
 {
-	unsigned int bucket = hash(key) % N_BUCKETS;
-	context_map_node_t **n;
-	for (n = &table[bucket]; *n; n = &(*n)->next)
-		;
-	*n = malloc(sizeof(context_map_node_t));
-	if (!*n)
-		goto err;
-	(*n)->key = key;
-	(*n)->map = map;
-	(*n)->next = NULL;
-	return 0;
-err:
-	syslog(LOG_ERR, "add_to_hashtable: allocation error");
-	return -1;
+	context_map_node_t *node = calloc(1, sizeof(*node));
+	if (!node)
+		return NULL;
+	node->key = strdup(key);
+	node->value = strdup(value);
+	if (!node->key || !node->value) {
+		free(node->key);
+		free(node->value);
+		free(node);
+		return NULL;
+	}
+	return node;
+}
+
+static void free_cache_node(context_map_node_t *node)
+{
+	if (node) {
+		free(node->key);
+		free(node->value);
+		free(node);
+	}
+}
+
+static void append_cache_node(context_map_node_t **table,
+			      context_map_node_t *node)
+{
+	context_map_node_t **p = &table[hash(node->key) % N_BUCKETS];
+	while (*p)
+		p = &(*p)->next;
+	*p = node;
 }
 
 static int parse_category(ebitmap_t *e, const char *raw, bool allowinverse,
@@ -379,7 +389,7 @@ static void destroy_domain(domain_t *domain)
 		context_map_node_t *ptr;
 		for (ptr = domain->trans_to_raw[i]; ptr;) {
 			context_map_node_t *t = ptr->next;
-			free(ptr);
+			free_cache_node(ptr);
 			ptr = t;
 			tr++;
 		}
@@ -389,10 +399,7 @@ static void destroy_domain(domain_t *domain)
 		context_map_node_t *ptr;
 		for (ptr = domain->raw_to_trans[i]; ptr;) {
 			context_map_node_t *t = ptr->next;
-			free(ptr->map->raw);
-			free(ptr->map->trans);
-			free(ptr->map);
-			free(ptr);
+			free_cache_node(ptr);
 			ptr = t;
 			rt++;
 		}
@@ -656,54 +663,43 @@ static int add_base_classification(domain_t *domain, char *raw, char *trans)
 	return -1;
 }
 
-static int add_cache(domain_t *domain, char *raw, char *trans)
+enum cache_direction { RAW_TO_TRANS, TRANS_TO_RAW, BOTH_DIRECTIONS };
+
+static int add_cache(domain_t *domain, const char *raw, const char *trans,
+		     enum cache_direction direction)
 {
-	context_map_t *map;
+	context_map_node_t *forward = NULL, *reverse = NULL;
 
 	if (domain->cache_entries >= CACHE_MAX_ENTRIES)
 		return 0;
 
-	map = calloc(1, sizeof(context_map_t));
-	if (!map)
-		goto err;
-
-	map->raw = strdup(raw);
-	if (!map->raw) {
-		free(map);
-		goto err;
-	}
-	map->trans = strdup(trans);
-	if (!map->trans) {
-		free(map->raw);
-		free(map);
-		goto err;
-	}
-
-	log_debug(" add_cache (%s,%s)\n", raw, trans);
-	if (add_to_hashtable(domain->raw_to_trans, map->raw, map) < 0) {
-		free(map->trans);
-		free(map->raw);
-		free(map);
+	/* Publish configured pairs only after both directions are allocated. */
+	if (direction != TRANS_TO_RAW &&
+	    !(forward = new_cache_node(raw, trans)))
 		goto err;
-	}
-
-	if (add_to_hashtable(domain->trans_to_raw, map->trans, map) < 0)
+	if (direction != RAW_TO_TRANS &&
+	    !(reverse = new_cache_node(trans, raw)))
 		goto err;
-
+	if (forward)
+		append_cache_node(domain->raw_to_trans, forward);
+	if (reverse)
+		append_cache_node(domain->trans_to_raw, reverse);
 	domain->cache_entries++;
 	return 0;
 err:
+	free_cache_node(forward);
+	free_cache_node(reverse);
 	log_error("%s: allocation error", "add_cache");
 	return -1;
 }
 
-static context_map_t *find_in_table(context_map_node_t **table, const char *key)
+static const char *find_in_table(context_map_node_t **table, const char *key)
 {
 	unsigned int bucket = hash(key) % N_BUCKETS;
 	context_map_node_t **n;
 	for (n = &table[bucket]; *n; n = &(*n)->next)
 		if (!strcmp((*n)->key, key))
-			return (*n)->map;
+			return (*n)->value;
 	return NULL;
 }
 
@@ -903,7 +899,7 @@ static int process_trans(char *buffer)
 				return -1;
 			}
 		}
-		if (add_cache(parser_domain, raw, tok) < 0)
+		if (add_cache(parser_domain, raw, tok, BOTH_DIRECTIONS) < 0)
 			return -1;
 	}
 	return 0;
@@ -1008,14 +1004,12 @@ exit:
 	return NULL;
 }
 
-static char *find_in_hashtable(const char *range, domain_t *domain,
-			       context_map_node_t **table)
+static char *find_in_hashtable(const char *range, context_map_node_t **table)
 {
 	char *trans = NULL;
-	context_map_t *map = find_in_table(table, range);
-	if (map) {
-		trans = strdup((table == domain->raw_to_trans) ? map->trans :
-								 map->raw);
+	const char *value = find_in_table(table, range);
+	if (value) {
+		trans = strdup(value);
 		if (!trans) {
 			log_error("find_in_hashtable: allocation error %s",
 				  strerror(errno));
@@ -1880,10 +1874,7 @@ err:
 
 /*
  * Cache a translation computed for a raw level taken from a client request.
- * add_cache() also makes raw the answer for trans in trans_to_raw, and
- * parse_raw() accepts many spellings of one level (leading zeros, signs,
- * numbers that wrap, unsorted or overlapping categories), so only the
- * canonical spelling, the one compute_raw_from_trans() returns, is cached.
+ * Keep noncanonical variants from consuming additional cache entries.
  */
 static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
 {
@@ -1892,7 +1883,7 @@ static int add_cache_from_raw(domain_t *domain, char *raw, char *trans)
 	char *canonical = l ? mls_level_to_string(l) : NULL;
 
 	if (canonical && !strcmp(canonical, raw))
-		rc = add_cache(domain, raw, trans);
+		rc = add_cache(domain, raw, trans, RAW_TO_TRANS);
 	free(canonical);
 	if (l) {
 		mls_level_destroy(l);
@@ -1918,7 +1909,7 @@ int trans_context(const char *incon, char **rcon)
 
 	domain_t *domain = domains;
 	for (; domain; domain = domain->next) {
-		trans = find_in_hashtable(range, domain, domain->raw_to_trans);
+		trans = find_in_hashtable(range, domain->raw_to_trans);
 		if (trans)
 			break;
 
@@ -1944,8 +1935,8 @@ int trans_context(const char *incon, char **rcon)
 		}
 
 		if (lrange && urange) {
-			ltrans = find_in_hashtable(lrange, domain,
-						   domain->raw_to_trans);
+			ltrans =
+				find_in_hashtable(lrange, domain->raw_to_trans);
 			if (!ltrans) {
 				ltrans = compute_trans_from_raw(lrange, domain);
 				if (ltrans) {
@@ -1966,8 +1957,8 @@ int trans_context(const char *incon, char **rcon)
 				}
 			}
 
-			utrans = find_in_hashtable(urange, domain,
-						   domain->raw_to_trans);
+			utrans =
+				find_in_hashtable(urange, domain->raw_to_trans);
 			if (!utrans) {
 				utrans = compute_trans_from_raw(urange, domain);
 				if (utrans) {
@@ -2067,7 +2058,7 @@ int untrans_context(const char *incon, char **rcon)
 
 	domain_t *domain = domains;
 	for (; domain; domain = domain->next) {
-		raw = find_in_hashtable(range, domain, domain->trans_to_raw);
+		raw = find_in_hashtable(range, domain->trans_to_raw);
 		if (raw)
 			break;
 
@@ -2082,24 +2073,8 @@ int untrans_context(const char *incon, char **rcon)
 		} else {
 			raw = compute_raw_from_trans(range, domain);
 			if (raw) {
-				char *canonical = find_in_hashtable(
-					raw, domain, domain->raw_to_trans);
-				if (!canonical) {
-					canonical = compute_trans_from_raw(
-						raw, domain);
-					if (canonical &&
-					    strcmp(canonical, range))
-						if (add_cache(domain, raw,
-							      canonical) < 0) {
-							free(canonical);
-							free(range);
-							free(raw);
-							return -1;
-						}
-				}
-				if (canonical)
-					free(canonical);
-				if (add_cache(domain, raw, range) < 0) {
+				if (add_cache(domain, raw, range,
+					      TRANS_TO_RAW) < 0) {
 					free(range);
 					free(raw);
 					return -1;
@@ -2113,34 +2088,12 @@ int untrans_context(const char *incon, char **rcon)
 		}
 
 		if (lrange && urange) {
-			lraw = find_in_hashtable(lrange, domain,
-						 domain->trans_to_raw);
+			lraw = find_in_hashtable(lrange, domain->trans_to_raw);
 			if (!lraw) {
 				lraw = compute_raw_from_trans(lrange, domain);
 				if (lraw) {
-					char *canonical = find_in_hashtable(
-						lraw, domain,
-						domain->raw_to_trans);
-					if (!canonical) {
-						canonical =
-							compute_trans_from_raw(
-								lraw, domain);
-						if (canonical)
-							if (add_cache(
-								    domain,
-								    lraw,
-								    canonical) <
-							    0) {
-								free(canonical);
-								free(lraw);
-								free(range);
-								return -1;
-							}
-					}
-					if (canonical)
-						free(canonical);
-					if (add_cache(domain, lraw, lrange) <
-					    0) {
+					if (add_cache(domain, lraw, lrange,
+						      TRANS_TO_RAW) < 0) {
 						free(lraw);
 						free(range);
 						return -1;
@@ -2156,35 +2109,12 @@ int untrans_context(const char *incon, char **rcon)
 				}
 			}
 
-			uraw = find_in_hashtable(urange, domain,
-						 domain->trans_to_raw);
+			uraw = find_in_hashtable(urange, domain->trans_to_raw);
 			if (!uraw) {
 				uraw = compute_raw_from_trans(urange, domain);
 				if (uraw) {
-					char *canonical = find_in_hashtable(
-						uraw, domain,
-						domain->raw_to_trans);
-					if (!canonical) {
-						canonical =
-							compute_trans_from_raw(
-								uraw, domain);
-						if (canonical)
-							if (add_cache(
-								    domain,
-								    uraw,
-								    canonical) <
-							    0) {
-								free(canonical);
-								free(uraw);
-								free(lraw);
-								free(range);
-								return -1;
-							}
-					}
-					if (canonical)
-						free(canonical);
-					if (add_cache(domain, uraw, urange) <
-					    0) {
+					if (add_cache(domain, uraw, urange,
+						      TRANS_TO_RAW) < 0) {
 						free(uraw);
 						free(lraw);
 						free(range);
-- 
2.56.1

