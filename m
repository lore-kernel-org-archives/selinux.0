Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920799;
	b=WHkbH79IUjd8NdIN37pf/QytYedv1dmypV2/dtTbDlVZIQfG2wDdzTvTRMTSCNUvHRdD
	 EbuQOQ4/4naLI6Fh0eZ6WBCl4mm3KhklMqE3aJ2RQzQhvt0Yo9oSEK4rCCZphvJ7kHLsp
	 D3c/NW6whJY6qFKMdlp8PIihrITY974uGlR2tqSB4T6OVSzP87wTum4vNZEghbDWOmi7v
	 /36Nx4n2WjzvPtndRr4FfcOpiOYmYd5XLVdLtbOTh2Yu+BJ3d6sLCcGslUoSwqjdrxNL3
	 sIF8MGYwVYuplhoQ2U/+WM8ogyAKQ0txaQJPVBnvUwHhSVzo2Q9IT820DGTOtO0theg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=deY4aYf/pqHvVvlg0eAh/P6shh7b5Rw93iA4U1sgTkU=;
	b=JDan8cPv9RpEK5kEHMw0iOaZEKCCoHOILeWtFncRY2OaPR5Qt5C/BJfRRYWlvR1bBRtN
	 bpsyvgrC0IPsbItWOOSPzG0ThppiQPTqryO473IdG07m+lOrxGZfBHR5ZW6OlwNTyptU2
	 CvEYcNRgaGXrRHg34m1wOiZG4dpSlzPECEJiOcZVSgYRUBZKrARtcgB/wkvO1v3WitvZs
	 ymp7a5YJ8bZoAMiF1BipSsz4gVZyHaI3nGCOvnUIaAQtxfyoEmPWkuN4vEfmCnixje7Xp
	 QOidtG1/0r7qftY185vMSqHj4MmhB2EHdZSV3iB3VfTBEy3okOItwS9gTMMgdLpkfDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua6LmANf;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9652606A31D
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9652606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua6LmANf
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92123971d1bso20841976d6.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920798; x=1797525598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deY4aYf/pqHvVvlg0eAh/P6shh7b5Rw93iA4U1sgTkU=;
        b=Ua6LmANfvSYfjSiRfLaHoqPiUtID2SnXW5hHdMlqTyOqk8iSWujy7EC/UGp6VHR75t
         e0WqrA0HV94w2DJTf8HsvthzjUiLJAAk7ZTSRMRTVEqF5EROAIpT3pW2iJD3LdKXvJT+
         Dql0SUlK6nwAybI9Iy3j9qaIDMp/aqz5m0Lt8x63uGmi0QouMxljrCdhz1FdjwoeJOCg
         4y7cfoLsgVyABKuITXdM7kRedY9rLTJsubnbVPYKjQcdZYBXW03k6xskNFWZiNfRw0/6
         vURTmB4/OHnMQLf1Sf2240jgTWdJFDo/dlbiWDb9c2LrgxVFdKJB4BFU4yiTh9RlsnPL
         HpaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920798; x=1797525598;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=deY4aYf/pqHvVvlg0eAh/P6shh7b5Rw93iA4U1sgTkU=;
        b=J0TEhclRvMhIfGKZh7CpxqFJSrj73LhAYhrAMJZxtZYiXyX/zzBHgEOCjV4YKbfvTZ
         WWt3phLAcW5ubld6kV7QzOHWD5IsozFcswfm89TsgQewpmjgKv8pXGadvt0KDqdiHK81
         XngSUNEaWZAVV4AM5OdCng5PBDsdNeG5uBtq8cxMUcf4qPCHoVarzCurY4XOATZx2dop
         7rcxZyKeW5Hx2z+d9/6nYYWl40aos/+r6BRYyvP96Cn2LjGzFKewr9xOWmE0DYGYJ5B+
         KShOqiMAynW+CsecuqkxdrPVWL/VPogTQ8/WN3uIai46gLorxHv5Z8W4ccltNSpYo05m
         W67g==
X-Gm-Message-State: AB4q+uE+JtRumHLIVXUmi3e6KW5EUe0MdA1EuF0f5ToqPWZB3LIgMQDX
	v9Z2RyzJ/s41be5HBTLGgb+bVcvF9whP6o9AaIXlBOiFhMRbXVFjs0r08HXXs6H1
X-Gm-Gg: AZFdTZeHWAtugVjClHLZnkcW7aw0isCnyx3S4Tzh3jemOwNEef7/pIaBYRwDZprLt/k
	cg6aEkepzqQUuXKMTcg13x0xkKaokSF525sh5seWiPnVojWimpYvsZIyXVTajiGUJOSbiJc+HXo
	g2C5S0wHg7uwNlflbFUhkCJ66MbK966p5X7qCyEZrcygGIAoN4X1b/ZlDiFcFbdFd5aQdA186xg
	R48k0snRld4kPotoxyymPuwX4Tmek53uitsmcFsNRsLEvugyeLquncqOx45yzE7vo/OjTfxy4C0
	Zp9LMixVQ8tokPNivuzMi6MWGv855It9D9FEmtdLvdwiDhm7QEhEujNmeOtHJfJ9LLZafVAGL55
	G8fHiES7lImsFMZonAottgrofbTzMqE5aLwnTUslN3U2MeoeIWjhTTLFmz8gWO320oeynOXdG9h
	moKWx+MQjr6zeGgdJ5De0Ur6R9y+JOdw+TSH2LnifPKo2Mnj7h1dH9JznBfMa62PhzLGgr9AMAx
	0IZuyrZ77oK6i/lEMjM2iE1BxfslJXyBqZwyp1pKogMtJ4cPgPpJGHWjG1H954t8daDZgLFBEXD
	FocKTwmwKfBxFYU532BV0v+0iVN+uVb9dFFZwP+zROA2X9WvrC9T2H5nzKPA+SceAVpIhWwm46V
	0BFKg1ERWupUnmRSEsH8k96HKoWD/dgVGfXL4jPt4+0f/8sV3/er3ampYtjIcR8ksVTiDDZW7iB
	kI/wnA16Nd1DKtlCY18Naw6AlvB6vlngFBk89T8YgK8BZW
X-Received: by 2002:a05:6214:5710:b0:921:da51:8a7b with SMTP id 6a1803df08f44-923c36a4c54mr98029596d6.17.1796920792293;
        Thu, 10 Dec 2026 08:39:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 31/35] libsepol: handle selected tunable rules as unconditional rules
Date: Thu, 10 Dec 2026 11:39:15 -0500
Message-ID: <20261210163920.26034-31-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
References: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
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

