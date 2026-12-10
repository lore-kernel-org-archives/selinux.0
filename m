Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933667;
	b=Q0o7PVC7g/1zXPcqkFQIPvigvO7jWCgCBhNhuiOdVo1xFjIJXAStW3kByp/hIxQnBHC9
	 qXjg7QexsRVP+qyzvivF9D5uDaPvHAdMn3AJkbl6uAJ5sx8GnsyBx3hyOWUW/n94iwrgE
	 Qqhwc/1GOiNjsW6s3t69Jxr6POERaK6d0/+M/Npi/xXyWsl/uyRQvPdPufPY12Dn/uBzu
	 geSz3t3YtMOh/1gMXQ/YDwfmKd7dkRNkPkEx/wGFSwQVZquqcwnt6tdzWOk9HVYMjWA5I
	 mTVd+TpTDVHdYJ6sMB13CNYyYg2KevQAtAwXijxBCtee/WPgtCXVhPS4QuYVgYTwg6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YlNhRKyhCc7+wPnPzqacQ0fe94hcRCAr+Rl82ZTk3fM=;
	b=oR0vx9OCFBToi53UOe5zhfAWYj8YcqLxGU+M1mrshkO7ZM9kbxqRH7r8E81U3Xc154oL
	 4W8IVYSI3KCtOxCesoqXe3YS7MCnbK49zkKtn1erc1NOucVd4ugbu29CC08Cf1OB0lLQw
	 KlpxLuwBwRJvJRxWnLJIkNIpzzYrVUngJKEgTsiI0eEgRXrYZX7blLY3ZGvgLeGFFD8Mp
	 1eDZttWYw6Q3fJ2X5Ythxz5n9dxVB2gG5J0qzGzzUVySiy9EN64T8g8H2kQ5FGfHXfdd3
	 t6l9Eg3fS3gyQQlVdfqAFm96iObHeKsl7c2sxFCYqB/LHE8jtoYH3b5Qi+gFaAjpazA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1HvfbW+;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFCA606A32D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d1HvfbW+
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5366ae57896so912951cf.3
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933666; x=1797538466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YlNhRKyhCc7+wPnPzqacQ0fe94hcRCAr+Rl82ZTk3fM=;
        b=d1HvfbW+tIwAyNPCjZ9EhEOL8lRyNtHlijeZmPVjY/Y4aepyRoyvXqpE+O1DjX8zo2
         l4/VPb9buSGu03OULAq9bTaKOoCGuy0UpSEtprjsHe+GIh+gsMnlPJHsHX5O1wYoJ2YP
         oaEo9fcu5AAzo9xX1XeooddN1GRtY6CZTP1VrHF0kQR4qC/zdnkx0YRVxKzj1b0ngyoG
         gsLx+28HXV6beo3f9u3uFireHd5n0oh3EzYbydX7wXnV/WnSn2PI1tRaSof+rPBWWRLn
         OrESHeqjphL46eEMKdLYaPVFXBa1iUoAunOdcZQGqZv9jLNKTiNHidIy9++lm26v71pA
         CG1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933666; x=1797538466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YlNhRKyhCc7+wPnPzqacQ0fe94hcRCAr+Rl82ZTk3fM=;
        b=fWAgx8sVFM3U0ZO3+l5jQe2rBk/hPCu4Ed1hceBD3xJ8K9sEls74slnVANTdY/dY7Z
         l9l4TI5kvKwaLHb6delntNz+BdA6i+UtPZP9SYDi+gYM9Cok5lr5wy7rFpnAgwr7n5Uq
         tcvx4pnzuT7/7XI9Z6UTG0F8rmwjSUy1hwaq8T/vuDmn3PhTQ6tWGmpi77YzdMRhVb4h
         MQkbTYTIE7k9i/hXeap2r+GEqJSasTV87f/Yj0UqbyAgKSiF6eGxglJFNoD7w+e1lOG5
         gcp90N1kTIQpjRangcWtyQiuo3/BWUo8WyGpiicbDmgSnajxToZ6p9uIj19qWAoFrucK
         jL2g==
X-Gm-Message-State: APuU4Z9+oiRiwu35B2Y7iz2d7wzBZXAiN/4IIGrXR4lR08bL83TJD61V
	kc5ERBjIiDhPOQAXLuQYIP1fsSSy3Wgj37bB2IKUltjT3lwvXq+d/DzW7u8Z0JVF
X-Gm-Gg: AZFdTZeFjxTjCnaBbio8wRS1fOxvH3BMTyGGJ7Ee+/NW96OdWfVaMOkv2EN/VmBxlIa
	NxP5qKnfH8P5OTjkH6UJ+pGWHCPwhiUzyseuJJbRRWG2wFjNyDX1MrkxDs+hPLv72nXHAeBND9y
	IcTLyW2+qMY66s1Y4TdB9vcwjBPMPztJtIcVN0yzA3pCBEgfG9e7eGuB3ooCADhc2vckBprGWeK
	SEbkrL/eUIApo79EDzG2nEV2O1Yf0b0lyfihITLHx1HbdQhLrfddkIqWwpIMSynmTEP/LZPj89Z
	3SswCAQ+1jKB9ijiqd/eLKILAgfgPWXk3UGhyOUfq+D+jVBg1ogeyDcZ1XolMO1wCngHOPWt6OL
	2DM7HB66nfFlO/DnF5utGW1ShZuJZoURf7x9fZFybbnMUg0kRkYtgtal5pRL0cSWcCrbW30tSBy
	P2h/KNJHILhyQ3rqb/Cj+5KR34/wNRdLBvY3q7fljkwJ1IE+3ybTagIS6gafq60cZeJ1/YlmZA6
	tV6iUZbjHc26SQQBMM2dY6LAEffzVPGN8V2Qy9dg+NKMf7rxHw+3WMbB0pPdcdnV+3CzcPUsOis
	PeStj6aiS2IO59AqUHwseNIXEnFHlLcrfJ+Qf50DkTOf8piw35dgBRxHPTAKFAcS4pNeyOZt7Jb
	oAxxSYTAmzLUZWB7159oUekqMZJMswt4rlnd6NuneZPi4n40OIILIf9rDWwwMaHIO6r2iFxP9SM
	e4LZyS+o9o96XDR+15rR3PKKr9GKf2LwDd0J7xj2/9c75Erg==
X-Received: by 2002:a05:622a:191e:b0:55d:81ee:539 with SMTP id d75a77b69052e-55e98f9080dmr14562371cf.10.1796933665814;
        Thu, 10 Dec 2026 12:14:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm3120206d6.32.2026.12.10.12.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:14:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/4] libsepol: handle selected tunable rules as unconditional rules
Date: Thu, 10 Dec 2026 15:14:10 -0500
Message-ID: <20261210201411.28389-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
References: <20261210201411.28389-1-stephen.smalley.work@gmail.com>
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

Use the same expansion path for declaration rules and the selected
branch of a discarded tunable. Copy assertions for later checking or
expand them when requested. Propagate a failed assertion copy instead
of continuing with an incomplete rule set.

Reference: ANT-2026-NANC8E68
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/expand.c | 61 +++++++++++++++++++++----------------------
 1 file changed, 30 insertions(+), 31 deletions(-)

diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 878e9e0580e7..1d06789313c3 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -2320,6 +2320,8 @@ static int cond_node_map_bools(expand_state_t *state, cond_node_t *cn)
 	return 0;
 }
 
+static int expand_unconditional_rules(expand_state_t *state, avrule_t *rules);
+
 /* copy the nodes in *reverse* order -- the result is that the last
  * given conditional appears first in the policy, so as to match the
  * behavior of the upstream compiler */
@@ -2348,9 +2350,7 @@ static int cond_node_copy(expand_state_t *state, cond_node_t *cn)
 		}
 
 		rules = (cur_state == 1) ? cn->avtrue_list : cn->avfalse_list;
-		if (cond_avrule_list_copy(state->out, rules,
-					  &state->out->te_avtab, NULL, NULL,
-					  state->typemap, 0, state))
+		if (expand_unconditional_rules(state, rules))
 			return -1;
 
 		return cond_node_copy(state, cn->next);
@@ -3067,6 +3067,31 @@ err:
 	return -1;
 }
 
+static int expand_unconditional_rules(expand_state_t *state, avrule_t *rules)
+{
+	for (; rules; rules = rules->next) {
+		if (rules->specified &
+		    (AVRULE_NEVERALLOW | AVRULE_XPERMS_NEVERALLOW)) {
+			if (!state->expand_neverallow) {
+				if (copy_neverallow(state->out, state->typemap,
+						    rules)) {
+					ERR(state->handle,
+					    "Error while copying neverallow.");
+					return -1;
+				}
+				continue;
+			}
+			state->out->unsupported_format = 1;
+		}
+		if (convert_and_expand_rule(
+			    state->handle, state->out, state->typemap, rules,
+			    &state->out->te_avtab, NULL, NULL, 0,
+			    state->expand_neverallow) != EXPAND_RULE_SUCCESS)
+			return -1;
+	}
+	return 0;
+}
+
 /* 
  * Expands the avrule blocks for a policy. RBAC rules are copied. Neverallow
  * rules are copied or expanded as per the settings in the state object; all
@@ -3091,7 +3116,6 @@ static int copy_and_expand_avrule_block(expand_state_t *state)
 
 	while (curblock) {
 		avrule_decl_t *decl = curblock->enabled;
-		avrule_t *cur_avrule;
 
 		if (decl == NULL) {
 			/* nothing was enabled within this block */
@@ -3112,33 +3136,8 @@ static int copy_and_expand_avrule_block(expand_state_t *state)
 			goto cleanup;
 
 		/* copy rules */
-		cur_avrule = decl->avrules;
-		while (cur_avrule != NULL) {
-			if (!(state->expand_neverallow) &&
-			    cur_avrule->specified &
-				    (AVRULE_NEVERALLOW |
-				     AVRULE_XPERMS_NEVERALLOW)) {
-				/* copy this over directly so that assertions are checked later */
-				if (copy_neverallow(state->out, state->typemap,
-						    cur_avrule))
-					ERR(state->handle,
-					    "Error while copying neverallow.");
-			} else {
-				if (cur_avrule->specified &
-				    (AVRULE_NEVERALLOW |
-				     AVRULE_XPERMS_NEVERALLOW))
-					state->out->unsupported_format = 1;
-				if (convert_and_expand_rule(
-					    state->handle, state->out,
-					    state->typemap, cur_avrule,
-					    &state->out->te_avtab, NULL, NULL,
-					    0, state->expand_neverallow) !=
-				    EXPAND_RULE_SUCCESS) {
-					goto cleanup;
-				}
-			}
-			cur_avrule = cur_avrule->next;
-		}
+		if (expand_unconditional_rules(state, decl->avrules))
+			goto cleanup;
 
 		/* copy conditional rules */
 		if (cond_node_copy(state, decl->cond_list))
-- 
2.56.1

