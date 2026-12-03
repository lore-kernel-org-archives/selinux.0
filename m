Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299380;
	b=WEZW6yV/M0aTlUehZUEzvVLaCgd2RaOisVYUp7vggUAxKNdKjCGY4+pliPwSdx9nVotf
	 lAgX7Dp8ANEwDQtp+0dxgdxAAUfSy9C1vQYSGGGKgAm3UF8PG91e5kfdDQoJnme2vohmB
	 rRr0I7PkD/9qteCjCjXqj70nVomZfdZsCdChLiXZmMU9g2sFM8EwUPY+BX1BaSYEZY7Me
	 eV40VybASYekAZURuUrlZDkaG28pLYummlhTA49dOTwg9lUHksO9R1oR+0vs1fQVh/i/k
	 YunL6y0eZFhSbCsL7NJdJEOCiBuRkZ4CnXc7csdLmXlCN+4kuw6o/rftRjG+oezIKzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299380;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gDn8NvoOQj2OKA2vFO7EELB5vVtUAs7VjU1ml85U20Y=;
	b=Dm1qz+AzGllr3UHTC8OsUZP2osf5QOw57YoDph/cDHmaCDhQ7VVNKMC359zYEp9D3VdX
	 zPAy/CN84LuDLSE8ehsvolGTW2lu+Z30IVeRMBaggFka24lvPv/JX2O1r4TPCrfs7WsUH
	 2NfN7D/KlGmYXUA/qiG6GVU3JQTOpAATpsPVY7EYUe0l3qghdImdspT4a2b/fBt1sXwGD
	 ftsbqQUpXq7EGz416gWn/kvUKurKwtNoCHVUfOcTqBB0n2aA+Vf/c5d6nve3xkpnEam3d
	 +cUoWKTZHRp/u+bO8ELElmG61ExnE+VyeIWTWeqcl95oiNkWGnZYgpzWVfalGJCISbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sondrup.io;
	spf=pass smtp.mailfrom=sondrup.io;
	dkim=pass header.d=sondrup.io header.i=@sondrup.io header.a=rsa-sha256 header.s=protonmail3 header.b=WKECWUFb;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AEE1606A32C
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 12:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AEE1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sondrup.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sondrup.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sondrup.io header.i=@sondrup.io header.a=rsa-sha256 header.s=protonmail3 header.b=WKECWUFb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sondrup.io;
	s=protonmail3; t=1796299375; x=1796558575;
	bh=gDn8NvoOQj2OKA2vFO7EELB5vVtUAs7VjU1ml85U20Y=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=WKECWUFbi7wA4XEFTFC8FtNsPP/PXaHuNQyRApjY4GPdR07OqLw19nrVSpAKoMd3+
	 PhcITzj8iLNuk0WNDDvvCirdTNCGFW6GpmvpdG5eWpr14+Ka0LPUX4OsiRhrhkTMUB
	 FKBfEzRNHJY4NCtk4QBqMrRagG6objJqIhltp7K1Uz8dtyGaW4cKoNvrM7wpOMscav
	 HL2VgS2nuqagvjinYAblFtnbwnWGAdfQFly0ncBD79+sr5UZj9KSFHE3BMNpP8ty91
	 bWVWeZKAFBGeH4sL06jD7yxef/aPXKLDKwtNOEBLsIwR0jc3ucJdqH73bbTi6OHEVD
	 bVJridMvQSt9w==
X-Pm-Submission-Id: 4jgCtk0grwz1DDXX
From: Kim Sondrup <kim@sondrup.io>
To: David Howells <dhowells@redhat.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Jeff Layton <jlayton@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	selinux@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] cachefiles: Use the cache's credentials for reads and writes
Date: Thu,  3 Dec 2026 12:02:10 +0000
Message-ID: <20261203120210.2-1-kim@sondrup.io>
X-Mailer: git-send-email 2.52.0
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

When a confined task (such as a container or VM running under
container_t) reads from a network filesystem with fscache under SELinux
enforcing, every cache read fails and data is refetched from the server.
Furthermore, since commit e2d46f2ec332 ("netfs: Change the read result
collector to only use one work item"), in-task copy-to-cache writes
(such as through memory mappings) are denied as well. Each failure logs
an SELinux denial:

  avc:  denied  { read } for  pid=... comm=...
    scontext=system_u:system_r:container_t:s0:c355,c657
    tcontext=system_u:object_r:cachefiles_var_t:s0 tclass=file

Cachefiles opens backing cache files with the cache's credentials, and
Documentation/filesystems/caching/cachefiles.rst ("Security Model and
SELinux") specifies that it should switch to those credentials when
accessing the cache. However, cachefiles_read() and __cachefiles_write()
do not switch, so vfs_iocb_iter_read() and vfs_iocb_iter_write()
revalidate access against the calling task's SID via
security_file_permission(), which gets denied.

Switch to the cache's credentials around the read and write operations,
matching cachefiles_prepare_write() and cachefiles_issue_write(). Primary
access checks remain enforced on the network filesystem inode, so the
task gains no unauthorized access. With this change, cache reads and
writes succeed under SELinux enforcing with zero denials.

Fixes: 047487c947e8 ("cachefiles: Implement the I/O routines")
Cc: stable@vger.kernel.org
Signed-off-by: Kim Sondrup <kim@sondrup.io>
---
Notes:

- Testing: Tested on an NFS server VM and client VM running SELinux
  enforcing with cachefilesd, mounting with -o vers=4.2,fsc. A podman
  container (container_t) reads a file twice, dropping the page cache
  in between.

  On 7.4.0-rc5 (Fedora Rawhide):
  1) Reading 512 MiB with dd (readahead):
                         cache reads  failed  NFS READs  AVC denials
     without the patch        1022      1022      1024        1022
     with the patch           1023         0         1           0

  2) Reading 64 MiB through a MADV_RANDOM mapping (netfs_read_folio):
                          first read            second read
                          cache writes  failed  cache reads  NFS READs
     without the patch        16384      16384          0       16384
     with the patch           16384          0      16384           0

  On CentOS Stream 9 (5.14.0-769.el9): 1024 of 1024 cache reads failed
  without the patch, 0 with it.

  On the Fedora debug kernel (PROVE_LOCKING, KASAN, DEBUG_ATOMIC_SLEEP),
  both tests pass with no KASAN or sleeping-in-atomic reports.

- Note on netfs ordering & dependencies: Moving the cache write into the
  reading task also allows a confined reader to reach a pre-existing netfs
  bug where a truncated cache write (e.g. from an unaligned RLIMIT_FSIZE)
  causes a NULL pointer dereference in netfs_retry_write_stream().
  That fix stands independently and has been posted to:
  https://lore.kernel.org/netfs/20261203104718.2-1-kim@sondrup.io/

- AI disclosure: Tracked down, investigated, and drafted with AI
  assistance (Claude, Gemini). I have reviewed the code change myself; it
  cleanly follows the existing cachefiles_begin_secure() /
  cachefiles_end_secure() pattern already used elsewhere in cachefiles.

 fs/cachefiles/io.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/cachefiles/io.c b/fs/cachefiles/io.c
index d05059822..3f68faf19 100644
--- a/fs/cachefiles/io.c
+++ b/fs/cachefiles/io.c
@@ -83,6 +83,7 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
 {
 	struct cachefiles_object *object;
 	struct cachefiles_kiocb *ki;
+	const struct cred *saved_cred;
 	struct file *file;
 	unsigned int old_nofs;
 	ssize_t ret = -ENOBUFS;
@@ -159,8 +160,11 @@ static int cachefiles_read(struct netfs_cache_resources *cres,
 	trace_cachefiles_read(object, file_inode(file), ki->iocb.ki_pos, len - skipped);
 	old_nofs = memalloc_nofs_save();
 	ret = cachefiles_inject_read_error();
-	if (ret == 0)
+	if (ret == 0) {
+		cachefiles_begin_secure(object->volume->cache, &saved_cred);
 		ret = vfs_iocb_iter_read(file, &ki->iocb, iter);
+		cachefiles_end_secure(object->volume->cache, saved_cred);
+	}
 	memalloc_nofs_restore(old_nofs);
 	switch (ret) {
 	case -EIOCBQUEUED:
@@ -310,6 +314,7 @@ int __cachefiles_write(struct cachefiles_object *object,
 {
 	struct cachefiles_cache *cache;
 	struct cachefiles_kiocb *ki;
+	const struct cred *saved_cred;
 	unsigned int old_nofs;
 	ssize_t ret;
 	size_t len = iov_iter_count(iter);
@@ -351,8 +356,11 @@ int __cachefiles_write(struct cachefiles_object *object,
 	trace_cachefiles_write(object, file_inode(file), ki->iocb.ki_pos, len);
 	old_nofs = memalloc_nofs_save();
 	ret = cachefiles_inject_write_error();
-	if (ret == 0)
+	if (ret == 0) {
+		cachefiles_begin_secure(cache, &saved_cred);
 		ret = vfs_iocb_iter_write(file, &ki->iocb, iter);
+		cachefiles_end_secure(cache, saved_cred);
+	}
 	memalloc_nofs_restore(old_nofs);
 	switch (ret) {
 	case -EIOCBQUEUED:

base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
prerequisite-patch-id: f31e2ece0968c9e7f898df7223a32b9a39fa7f79
-- 
2.55.0
