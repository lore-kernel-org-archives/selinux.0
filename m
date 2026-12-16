Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409651;
	b=NUjpJ1GC+7g7GapuySiU8dvV2A//Ck6c6EtlAMBHfQWXkPkDn3KSuPxj5kUqJn0Gpuom
	 NfplI8/Ta+7VDhAJom5EH+yFdQvj1UvdUglf61G5oJ1OHGYPyJQILgX4bTOYtHZAX9cZs
	 0M3Mf/RYvBHaqTEnWstuwYEHBPTVpiEFOPuOC/u9n1K4fW3GC0lZXs/zOTLaYnQVy0O5c
	 pBkGodzDKPZkwAgB+63h1+Q1jCdGXwMEIGyegknwGVIPyJt/JVoYzJ1bxIifyrNlvgaPT
	 1ljSSlJ9uiVmLXJF9Koz6+7l10ZBHEjClLxsdkGdvUoJ928oj8PpwRMidzA/eQ4Z/7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409651;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=swzWQ+fGVldIN6vKZGdcXkNRDAtWIfYQFLJHOwZQAf0=;
	b=HQl07jR3IKmhrPWeAIZnI/CCEjpBSzkx2OYHBNHcXFjZHoLoj/+uik7/FAIUd4ueph9M
	 wKgy8IBu/64ddPuhHFBK3VChZZv9YfS1mry6TlJ0iPZqG4iDr04fyfCpSwF4If8dv8fi8
	 0Z25htEkZg5qp/j78PcPkYix+/U6a1p4pvtbZfwTFo6OKxa6vzblQ3yoFHSXEmR7fA27u
	 ilyDVgL03jEkmpPWHH3Mr/o4Ng0cJ70ytj1sGNlE/vBvbzgKlaMzoAeoPxARY51ckkDnW
	 qenOp3KTwXwU03udpcylMpLHC7pjtpTyra+mvTjD4LM+gHObLjffnKYSlD9okKbeOww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFeWa05h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDDA5606A326;
	Wed, 16 Dec 2026 08:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MFeWa05h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04601F01565;
	Wed, 16 Dec 2026 08:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409651;
	bh=swzWQ+fGVldIN6vKZGdcXkNRDAtWIfYQFLJHOwZQAf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MFeWa05hqDgmcM4Pg5ZxtamC9ZiQAawYBUNYt/9SVgHXlOMYr4sSOv0/xKFkrclHj
	 hTN/X+ZzGvPii3CqClHMk9zFm+NIYz0vX4q4jKyGdmM7Xya/IZAXft6zHvt8DtlaO+
	 3LGhdvzU5RHyHAMAwxJJVyb1xsLHAC1Npkk6iIfmeygzWpu6o7GHln76hEa/nAnn6r
	 GQ+T3V1pzEcDACcsdw9J8mcRooJOT2EvEFfLC5BteV7rn2P+zzJXRELu9Ed6kyXyHe
	 C5J0FCdO4S5lGbGfy3VvxPPe/TzJOwFJwEqBoIfNnc6Yiqk9bG6IIhQR+ai6Z4piE/
	 7Z/GotFtYA8Tw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	selinux@vger.kernel.org
Subject: [PATCH 04/19] selinux: use guard()s in flush_unauthorized_files()
Date: Wed, 16 Dec 2026 09:27:06 +0100
Message-ID: <80b46b5ea00ce2037d77b40ee2e355d3247caf0c.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use scoped_guard(tty_current) and guard(spinlock) in
flush_unauthorized_files() instead of get_current_tty()/tty_kref_put()
and explicit spin_lock()/spin_unlock(). This simplifies the code by
dropping the explicit unlock and put and one level of indentation, as
the !list_empty() block becomes an early break.

no_tty() is still called only after both the lock and the tty reference
are dropped. drop_tty is converted to bool and the comment is
reformatted to the usual kernel style while at it.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Paul Moore <paul@paul-moore.com>
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: "Ondrej Mosnáček" <omosnacek@gmail.com>
---
Cc: selinux@vger.kernel.org
---
 security/selinux/hooks.c | 43 ++++++++++++++++++++--------------------
 1 file changed, 22 insertions(+), 21 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index eb948a11a743..3262301b5a74 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -2542,30 +2542,31 @@ static inline void flush_unauthorized_files(const struct cred *cred,
 					    struct files_struct *files)
 {
 	struct file *file, *devnull = NULL;
-	struct tty_struct *tty;
-	int drop_tty = 0;
+	bool drop_tty = false;
 	unsigned n;
 
-	tty = get_current_tty();
-	if (tty) {
-		spin_lock(&tty->files_lock);
-		if (!list_empty(&tty->tty_files)) {
-			struct tty_file_private *file_priv;
-
-			/* Revalidate access to controlling tty.
-			   Use file_path_has_perm on the tty path directly
-			   rather than using file_has_perm, as this particular
-			   open file may belong to another process and we are
-			   only interested in the inode-based check here. */
-			file_priv = list_first_entry(&tty->tty_files,
-						struct tty_file_private, list);
-			file = file_priv->file;
-			if (file_path_has_perm(cred, file, FILE__READ | FILE__WRITE))
-				drop_tty = 1;
-		}
-		spin_unlock(&tty->files_lock);
-		tty_kref_put(tty);
+	scoped_guard(tty_current) {
+		struct tty_struct *tty = scoped_current_tty();
+
+		guard(spinlock)(&tty->files_lock);
+
+		if (list_empty(&tty->tty_files))
+			break;
+
+		struct tty_file_private *file_priv;
+
+		/*
+		 * Revalidate access to controlling tty.
+		 * Use file_path_has_perm on the tty path directly rather than using
+		 * file_has_perm, as this particular open file may belong to another process
+		 * and we are only interested in the inode-based check here.
+		 */
+		file_priv = list_first_entry(&tty->tty_files, struct tty_file_private, list);
+		file = file_priv->file;
+		if (file_path_has_perm(cred, file, FILE__READ | FILE__WRITE))
+			drop_tty = true;
 	}
+
 	/* Reset controlling tty. */
 	if (drop_tty)
 		no_tty();
-- 
2.56.1

