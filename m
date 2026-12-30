Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660241;
	b=zbm5Mb/g6j7n+zNsvZBCCNu17I8v+C7+jicxQNhKt0VsnIiXVlQSZPJgvczNKqTEtZtT
	 oH04GFf2GHyqMJRNSJzaCO7qUKceRKO8uVO8vAErT3lOO7+pOfx21tNUvHG+CgiWUkK++
	 iVWfWRalhKT7eqQntoLO0+6D+HAFw/U+S9ECj+YkgOvt6TrUr45RZRNiy9gjQb829mVQb
	 BGsY5nDcrDsH66+Jm+PY4QyO2cItipQbF+7jRC30Sn++sgMtyqJJ9sLB2NGd7cJfjN4tG
	 ttKj9yKwNiM6pEYVXSoCmrVkMV5CjJjmlLhX2hMs/29HBXQJrpXb8ij8zsneHvnI3cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMY5Mp8Jx02Xw3vBxWzB1EHJcDUDSY76reUJPfgiyWM=;
	b=hOCQojOtSf+hKkIMGQLc8B8kWqGUS3oN5oR5hV09UsqasCdItlfFW3kKV5kdhtre8KCA
	 Yda20gGlEFdY71EXFOI+LFri+0JCJLtsRXvdl4Kg2NCj+btRDwMar81FJwBDu+pMNTwSw
	 U+wQCctC+1bbcHQTMS4TmQpWhrkGDCycYcRWOmx6lgNOXAdX1VjRnGA+ffcnq61Y28brr
	 OgP7GfB+sCy9t0ycu1HbqxOwwyj80RdxoiX1wkFMBv54nlSrZIUUFAh4Q/b+K6ez3/GNU
	 wpi9qmRiYOSCOUSCQ+dEcaxTCN7oH9FGQEqE6Jlt+vJ5GY1xIUvjS2EYs3E2naTD0Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKOpmMFk;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1083D606A684
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1083D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uKOpmMFk
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92679414c12so34765976d6.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660240; x=1799265040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMY5Mp8Jx02Xw3vBxWzB1EHJcDUDSY76reUJPfgiyWM=;
        b=uKOpmMFkfCQlg5EWJD+sC3fvvxiyckHLaHpQq/2rwpe/z9ToL12X48yYwtLJVW7aX9
         bLRhKBhRqUAx55S+x+99oJ6sBtWEWUtL7NsYvYX6MZwke6Qxv63wUNczZoxQxwJPJFS1
         mSixVi5KINHk9PM4LuHarNGPiM9TL6qrUx/qLEY0rPK7Fu++jYH92GnGwOvvqAHKTIgH
         HupQP7PjHv+o7BnSAvmauoQkWKrlFcYh9IB3WpkUHvH3xqtbdDO4AbNudi7ODdQiNLZ3
         SBz9MR7FA7G+NGLvXr2n0n1iYpJnNXkvy1j+4ivNDGohNWPLMiFiso5rk7tQnQNknvcs
         CXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660240; x=1799265040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMY5Mp8Jx02Xw3vBxWzB1EHJcDUDSY76reUJPfgiyWM=;
        b=qWfzzM6M9r3EDlA7DGQCOnPX39W4GDP548gMxRzw8uzvTJS0kLdNwoGgwdj7C6PboT
         EhNlCkmu/BBCTj68LpKB6Vgm9Mrh+Vbms3+3LtMcK6Qcded1dID9zoTLy1E+cVVVCtzB
         yTB8TQlbxSeRIw0gZNiH/wfrhj8PeGARk9u+tHu4odcHtg+ykswu9x09ZfQqEXFyXzQG
         ZKxvqLlFkc1T7slj1EZYHlXhNKVGh898v11uBl5/aDSJve/3FE8vLWykPMULCfnQ/D72
         8UQgHaRYAUDh8Yh+ogewzzJ7ONGZCJiY+XyO0JTN0TV3ybazkxiEuPyAMh3PGhAGeDxC
         WbfQ==
X-Gm-Message-State: AB4q+uFJd+fRuM9qDtCiV25u3nEeM8wSIsrEX6yTeWmK+H55447ksp4f
	xXQ15udOuOi9Q4ntFiU1LCzPGMJWosq7/b6xaBjX+amYoCb+qRooEdblXL9qHAzx
X-Gm-Gg: AZFdTZe0VPAtNba7PelxicYuz8Bkj8eGCnbXcxrcS+zrpqOLZSBhjTFKVrpWem8/hZ8
	p7rsXfDodzY9PBu8tzQokWs/iTqLLqfnMI/mNZ3eT+BD4liIcSkca9QZsPkounyjblimiWJtbom
	JIyYizbDzoZeYpf9ZrHHjNwlJl2L0uvTmXuZf9lpW5DV5H+w5dCP33lg36wP3zx9/AmcUe8swN9
	XLL7clJHjP/mLLcDiXOamQqwUC8AxOTb7cnM6RSFBb2UG8nnG96IRQXRoXogstLDOZvsOGSrn0u
	JEVRXhytrJjuXdKT3dAnhSYxZuXjSPbvZ3GghlONHsQ8QQmZRNNEjnqiDaV+b+5RSYw4Tjt3suh
	tH1wcdBi4dAxjPM6WwtIfzAT9BDzm7T4WKEDXjzPlzixWs4/fts181Byt5Mnm6TB6p29zLPSmJI
	aW45Hm/g3YB4bsZxLKnnYg2wi798FWz6ahBqU8cDJEBJ1P0rwxMZGQ19c67TQpj3XmgUCq7OdIG
	C4DAvsY2kqZ9KnM5Uxw3Vy1xyd5nzCkxWrDNCVuTUZhR3KLThUn0kdtL9UO8d3OS56JaOb01rZh
	57XUxQwALXyJ9+QjmzjMqaLQXiDkPHbEWnO2gxicMNRpUQleyIieF/SSiadmrnAyRsuGuxCoJA9
	9e9CjF1da8B6wOLzjs4+rqbGua/LvD34GDNlalWSlLFcEh099tzMi7/YbjVS4yc9fVHkzmaVZxy
	pFmWUDEzoxLvFWRzJeJTXbtKwisY+a0QJ+i22A19v95FZuP6fB1TlNja7TEKJkKQ9FI/cQ
X-Received: by 2002:ad4:5f8b:0:b0:924:796b:4b9e with SMTP id 6a1803df08f44-9249fcbeb1bmr500982286d6.36.1798660240040;
        Wed, 30 Dec 2026 11:50:40 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 31/37] libsemanage: genhomedircon: name the bad expression for a group member
Date: Wed, 30 Dec 2026 14:48:01 -0500
Message-ID: <20261230194807.4107545-32-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

fcontext_matches() reports a file context expression that cannot be
compiled through the handle that its caller passes.  The check of the
home roots passes it.  The check of the home directory of a group
member, which a login mapping for the group makes, does not: the
handle is NULL there, and the message is a NULL pointer dereference.

With a login mapping for a group, a member whose home directory starts
like such an expression, e.g. the home /var/www and a module with the
file context "/var/www(", makes semodule or semanage end with a
segmentation fault instead of the message

    Could not compile file context expression /var/www(: missing closing parenthesis

The commit would fail in either case.

Pass the handle.  The test has such an expression, for a member that
it could match and for members that it cannot match, for which it is
not compiled.

Fixes: 0629dfeadae9 ("libsemanage: genhomedircon: read file context expressions as PCRE")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               |  1 +
 .../regression/test_genhomedircon_group.c     | 30 ++++++++++++++++++-
 2 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index dbd21d6dd16a..5946a237f7a7 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -2124,6 +2124,7 @@ retry:
 		 * home root as well.
 		 */
 		fc_match_handle_t hand = {
+			.h_semanage = s->h_semanage,
 			.dir = home,
 			.matched = 0,
 			.within = home_root_above(s->home_roots, home),
diff --git a/libsemanage/tests/regression/test_genhomedircon_group.c b/libsemanage/tests/regression/test_genhomedircon_group.c
index 7a6308234077..4713b1e05641 100644
--- a/libsemanage/tests/regression/test_genhomedircon_group.c
+++ b/libsemanage/tests/regression/test_genhomedircon_group.c
@@ -74,6 +74,9 @@ static genhomedircon_settings_t s;
 static genhomedircon_user_entry_t *head;
 static semanage_user_t *user;
 static unsigned next_user, group_lookups, conflicts, missing_groups, labeled;
+static unsigned uncompiled;
+/* A file context of the policy that is no expression, if set */
+static const char *bad_context;
 static unsigned skipped_groups, skipped_users;
 static bool contexts_error;
 static int lookup_error, member_error, enum_error, enum_end;
@@ -239,6 +242,15 @@ int __wrap_semanage_fcontext_iterate(semanage_handle_t *sh,
 		semanage_fcontext_free(fcontext);
 		assert(rc == 0);
 	}
+	if (bad_context) {
+		semanage_fcontext_t *fcontext =
+			make_context(sh, bad_context, SEMANAGE_FCONTEXT_ALL);
+		int rc = fn(fcontext, arg);
+
+		semanage_fcontext_free(fcontext);
+		if (rc < 0)
+			return STATUS_ERR;
+	}
 	return STATUS_SUCCESS;
 }
 
@@ -418,6 +430,8 @@ static void count_msg(void *arg, semanage_handle_t *sh, const char *fmt, ...)
 	(void)sh;
 	if (strstr(fmt, "has a file context in the policy"))
 		labeled++;
+	if (strstr(fmt, "Could not compile file context expression"))
+		uncompiled++;
 	if (strstr(fmt, "is already mapped to"))
 		conflicts++;
 	if (strstr(fmt, "Can't find group named"))
@@ -454,7 +468,7 @@ static void reset(void)
 {
 	while (head)
 		pop_user_entry(&head);
-	conflicts = missing_groups = group_lookups = labeled = 0;
+	conflicts = missing_groups = group_lookups = labeled = uncompiled = 0;
 	skipped_groups = skipped_users = 0;
 	lookup_error = member_error = 0;
 }
@@ -655,6 +669,20 @@ int main(void)
 	reset();
 	semanage_list_destroy(&s.home_roots);
 
+	/*
+	 * A file context that cannot be compiled is an error with a message
+	 * that names it, for the home of a member as for a home root.  It
+	 * is only compiled for a home that it could match.
+	 */
+	bad_context = "/var/www(";
+	assert(map_group("user_u", "%www-data") != STATUS_SUCCESS);
+	assert(uncompiled == 1 && count_users() == 0);
+	reset();
+	assert(map_group("intern_u", "%interns") == STATUS_SUCCESS);
+	assert(uncompiled == 0 && count_users() == 2);
+	reset();
+	bad_context = NULL;
+
 	/* file contexts that cannot be read are an error */
 	contexts_error = true;
 	assert(map_group("intern_u", "%interns") != STATUS_SUCCESS);
-- 
2.56.1

