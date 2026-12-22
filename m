Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954960;
	b=xcUfBGST6Pv1HPtUI3oG9g1h8yhu59vfvn0+wTnfDqgsJexFfb6etxdmTpGiCFz8WMK7
	 4zgtgBoakB6tRugasm5pDffqP9jHP2Eyalr0Vm5LygYUA+DXMEI5SFzN5IrQ2c/t1RxKf
	 3aAbhh4VR0JiN6gSf2RTW9wlUteMRySHYls/YngfKKwHB+DQXiVDmFnhQE8YpvYYSGYgm
	 DTVcQSs9nMjVJEAa7hlkB05k5hvaK1Y6fJOdU0J8EWmrtuC53yGMtkyoxbqKlrf0U4zNb
	 WkMkTmuEn8qEzIELgz1tZwfBCtn4OnXnfR8iSBqD9sun/GtHrvYmRzgzshmAUldd6lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954960;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=X9o8s6iHJ3DRgRbsoRe7u0jX2OZ4muXvnMag0UB0mL8=;
	b=U7UGgBJgt8U2KKCjnaEpP33l9+q5AUKIxrQm5uLrLuH4ZnFGBxBeacWqi5/dACu6Krpa
	 B4tDt8XpWHmfYELvhVsCDbiFb7yZa9kxB/yls366/O4qHpY3phYlpGWg0kPAYY7eZdU8w
	 cnabWZ8LSq26qrl0z/XMZnDnjvV1ErCdMIu+x+i0EgSB5sbgkKimAzXJ0Xt3s0qZMW+K3
	 +WOXt2/0HbNCVUkacJfBDpE59eKwA9MPE50u5xVWXXqdPdFpTdjHTzHKJEFTK7mDIycKF
	 6hjqdH3M7L2P4/1bQrLFMObEt2WdBb22lmxdBtCQKCxNTTlXptczxExWMgggKqXDrIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j26gjClw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="bQ6Yvgt/";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j26gjClw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="bQ6Yvgt/";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FF0606A31A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 15:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FF0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j26gjClw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bQ6Yvgt/;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=j26gjClw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=bQ6Yvgt/
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 971882233F;
	Tue, 22 Dec 2026 15:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797954956; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=X9o8s6iHJ3DRgRbsoRe7u0jX2OZ4muXvnMag0UB0mL8=;
	b=j26gjClw+n5I56nN874Sj3dNtJdzhZP+uAg3Hk6qkIU76/hDohpKQ3L2IF4ZhdQvBE+Cjk
	L+2xtJhDHu/XQdHevZ+k2EkbbivSldnZiSE1dlWLdEmya3yEMAnR71hxHJYlN7EKrCPge6
	qCBG43zlu7KZUNOZNnjmGaasDrQ+3Yg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797954956;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=X9o8s6iHJ3DRgRbsoRe7u0jX2OZ4muXvnMag0UB0mL8=;
	b=bQ6Yvgt/SMydBbF+3gZB9jwjQPgP9pYP0yLFkLxFPOxR6+F0kbupODJohvT+vpW+iaNlce
	WHq3lXtQxxhQAiBA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=j26gjClw;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="bQ6Yvgt/"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797954956; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=X9o8s6iHJ3DRgRbsoRe7u0jX2OZ4muXvnMag0UB0mL8=;
	b=j26gjClw+n5I56nN874Sj3dNtJdzhZP+uAg3Hk6qkIU76/hDohpKQ3L2IF4ZhdQvBE+Cjk
	L+2xtJhDHu/XQdHevZ+k2EkbbivSldnZiSE1dlWLdEmya3yEMAnR71hxHJYlN7EKrCPge6
	qCBG43zlu7KZUNOZNnjmGaasDrQ+3Yg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797954956;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=X9o8s6iHJ3DRgRbsoRe7u0jX2OZ4muXvnMag0UB0mL8=;
	b=bQ6Yvgt/SMydBbF+3gZB9jwjQPgP9pYP0yLFkLxFPOxR6+F0kbupODJohvT+vpW+iaNlce
	WHq3lXtQxxhQAiBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0296313637;
	Tue, 22 Dec 2026 15:55:55 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QtDfNoudKmtVPwAAD6G6ig
	(envelope-from <cahu@suse.de>); Tue, 22 Dec 2026 15:55:55 +0000
From: Cathy Hu <cahu@suse.de>
To: selinux@vger.kernel.org
Cc: Cathy Hu <cahu@suse.de>,
	selinux@suse.de
Subject: [PATCH v2] python/semanage: reject an equivalence with a '*' that is not a whole component (bsc#1297098)
Date: Tue, 22 Dec 2026 16:55:39 +0100
Message-ID: <20261222155546.1767389-1-cahu@suse.de>
X-Mailer: git-send-email 2.56.1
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,suse.com:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 971882233F
X-Spam-Flag: NO

semanage fcontext -a -e accepts a regular expression as the source,
e.g.

    semanage fcontext -a -e /srv/x '/opt/selinux(/.*)?'

and writes it to file_contexts.subs. Since libselinux and libsemanage
support '*' as a whole-component wildcard in substitution sources, they
reject such an entry and fail to load the file: the commit fails in
genhomedircon, but the entry stays in file_contexts.subs, and from then
on selabel_open() fails for every caller, so rpm aborts every
transaction and restorecon and matchpathcon fail as well. With
"disable-genhomedircon = true" in semanage.conf nothing in the commit
reads the file, so semanage even exits with status 0 and the failure
only shows up afterwards.

Equivalences take paths, as semanage-fcontext(8) says. Reject a '*'
that is not a whole path component, the only form of wildcard
libselinux supports, before anything is written.

See bugreport: https://bugzilla.suse.com/show_bug.cgi?id=1297098

Fixes: 3340da21a789 ("libselinux: allow a '*' wildcard in file_contexts.subs_dist/.subs")
Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Cathy Hu <cahu@suse.de>
Reviewed-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/seobject.py | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index e56ac390..e0240d23 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -2385,6 +2385,11 @@ class fcontextRecords(semanageRecords):
         if substitute != "/" and substitute[-1] == "/":
             raise ValueError(_("Substitute %s is not valid. Substitute is not allowed to end with '/'") % substitute)
 
+        # libselinux only supports '*' as a whole path component and
+        # rejects file_contexts.subs otherwise, e.g. for a regular expression
+        if any("*" in c and c != "*" for c in target.split("/")):
+            raise ValueError(_("Target %s is not valid. '*' must be a whole path component, regular expressions are not supported") % target)
+
         if target in self.equiv.keys():
             print(_("Equivalence class for %s already exists, modifying instead") % target)
             self.equiv[target] = substitute
-- 
2.56.1

