Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945279;
	b=iGHtbanVa2dH3JYpWqRup0sN3dIrnlg2AMBmmXleAKh79IL7BFs1wbcSsvXd+dnhu4iw
	 KV9pUsmNxhJTS3hyU8leYJdsDXZPM/6uzCk7UT091AwcAOdGj0q4lclmh8qClSUM1bHix
	 zq9wBSGox6sFz/n/W7C2zXm+i/0NGAOzQjbFXlXXWmEXGtsiMrTZqDGuH8q4YdENsNJo/
	 yK3YNzhz7x9Wrov9QJjTeddU5PUqoNgMziHE4Eyt0JdIRW5zXQiEbDpKWn48UySPBF7Z5
	 Y6A38Yzv57SGl+vFAsw9R2Deh2c0fsRQ/g1UhmkH1Y3ZAX1qFTOwFbMXlgCd9RvzTTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945279;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=SpRosabYNpemA9Bmkd92CG6Js5sdQojYjZy6bD8MkJE=;
	b=ND02zRM/vtW6wRiEBtAnv98eby6NJAZkoHn7g61bxwSiVZFxO8wxSWcQ8UFJq3S///ld
	 LOjAkKTiHXq+Tj5CPqBXbo8P/O9x8W8ioOl0rlIIRG294q3+0FdFiMUqJIK+bdn6amOmw
	 Eh4KZKR8GwBgo625X5SAlyD2oq9059obRTbMtLewhWM6Ziy6i1KID6/1pnPdZdo5XSKVu
	 82Du6QBJu/Re8j79XFfCV6isDL5Jh424mm7AAmI+0eTtkg0j1sbf2SYzZbW0HMiJY2w+w
	 4ko0DjL7iP01Hz99MaoORgAZB/p+UqtVGAi6tkABDR9ek0ao/eBJtmrSTrVhZT5s9dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jbPpQ7Kh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H4wZnD1q;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jbPpQ7Kh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H4wZnD1q;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E477606A31A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 13:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E477606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jbPpQ7Kh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H4wZnD1q;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=jbPpQ7Kh;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=H4wZnD1q
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 7CACF22234;
	Tue, 22 Dec 2026 13:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797945276; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=SpRosabYNpemA9Bmkd92CG6Js5sdQojYjZy6bD8MkJE=;
	b=jbPpQ7KhsWRyIxnP1rmjQ6O914ZYOB9MYMRZgbtsYGxJH/mkXU7fYe9adWx6zJEUBN+Lxw
	Rpga9MIT64oXx7ACbFHdfl7qyS4h2xJ4x8Rz40MTqByM+SB2901+vu1qF089wynl52/fGc
	2Dco6PC/PBHLnZCook9a3Dtsv+W55mY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797945276;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=SpRosabYNpemA9Bmkd92CG6Js5sdQojYjZy6bD8MkJE=;
	b=H4wZnD1qkAgNPUlMB0bSMc11uc/4f9oVEOa5rI8JZfktWhVr06bzugpnKFtAF1xn+4uYnw
	Bj7R1dJrK4w4PZAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797945276; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=SpRosabYNpemA9Bmkd92CG6Js5sdQojYjZy6bD8MkJE=;
	b=jbPpQ7KhsWRyIxnP1rmjQ6O914ZYOB9MYMRZgbtsYGxJH/mkXU7fYe9adWx6zJEUBN+Lxw
	Rpga9MIT64oXx7ACbFHdfl7qyS4h2xJ4x8Rz40MTqByM+SB2901+vu1qF089wynl52/fGc
	2Dco6PC/PBHLnZCook9a3Dtsv+W55mY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797945276;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=SpRosabYNpemA9Bmkd92CG6Js5sdQojYjZy6bD8MkJE=;
	b=H4wZnD1qkAgNPUlMB0bSMc11uc/4f9oVEOa5rI8JZfktWhVr06bzugpnKFtAF1xn+4uYnw
	Bj7R1dJrK4w4PZAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 6B40813637;
	Tue, 22 Dec 2026 13:14:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id vQkQFrt3KmvAcgAAD6G6ig
	(envelope-from <cahu@suse.de>); Tue, 22 Dec 2026 13:14:35 +0000
From: Cathy Hu <cahu@suse.de>
To: selinux@vger.kernel.org
Cc: Cathy Hu <cahu@suse.de>,
	selinux@suse.de
Subject: [PATCH] python/semanage: reject an equivalence with a '*' that is not a whole component (bsc#1297098)
Date: Tue, 22 Dec 2026 14:13:35 +0100
Message-ID: <20261222131357.1749274-1-cahu@suse.de>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.com:url];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_THREE(0.00)[3];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Level: 

semanage fcontext -a -e accepts a regular expression as the source,
e.g.

    semanage fcontext -a -e /srv/x '/opt/selinux(/.*)?'

and writes it to file_contexts.subs. Since libselinux and libsemanage
support '*' as a whole-component wildcard in substitution sources, they
reject such an entry and fail to load the file: the commit fails in
genhomedircon, but the entry stays in file_contexts.subs, and from then
on selabel_open() fails for every caller, so rpm aborts every
transaction and restorecon and matchpathcon fail as well.

Equivalences take paths, as semanage-fcontext(8) says. Reject a '*'
that is not a whole path component, the only form of wildcard
libselinux supports, before anything is written.

See bugreport: https://bugzilla.suse.com/show_bug.cgi?id=1297098

Fixes: 3340da2 ("libselinux: allow a '*' wildcard in file_contexts.subs_dist/.subs")
Co-authored-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Cathy Hu <cahu@suse.de>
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

