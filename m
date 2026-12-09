Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816234;
	b=lQk1QbFsX9olVVhvqy13J91Iv7NhElUXbEUcZ8idr4HfPpZ9YQSr7QhYi3XK0w/C5oLh
	 b7kBKzkGrlAMbfrbcNuMK+e8aVpc1Xuf/F+xaVf34YOqWwNSuojuB5VQRyCP9nEOXX7qr
	 LjYq2IMjMIIlneZZMVpWjySW4Od4/Xuku8Ps/njUk+YPLfDEY0kbvJjlYN4sYBuWAAToY
	 MZMImo8bXRgaXJ7AEg3kbfXvbo3yEsit3fqlYegLNkmlVGmeylhEf3jDkfVHm8nx+Lwq1
	 47/+MoWhTP1cusO/Hzjj8uq82ZSDEY/uyQxUIMDe2ku17wetH0iGMxTmDtN2gqMrOpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816234;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2uSd304CCGj4dnSx+CZc6lEDSx3JGas288NmtRPBMh0=;
	b=RJqLwyOAP9YeBg0p/QoZAQ9X3UZV9MTOBf709HZ3118lIc5XVupS0oVTv7Rj5RNEQ7Sm
	 msv1V5ddtnK50AjgIBqBIu5auk5gTsbn6XpXy50pWzzOFex4Kfailt9uHGheuz2y4dPjP
	 2fA66oPXLjcyKENU++8pOmBADlLu2jGfmzYfJQvOyU7l7OoEnuEzAo3/Ifmftu0SymqK4
	 m+WfPipo9kuGUG024kUl3h2Y6MT2XQKvLRP3wlnfyZRfmKINpzMFH9sZq734bdpzNkBBB
	 AfZ1h4BsgnO2BpqKiUzSgZWMNpYdxUiW9vxjyb0/3jkWW46p3XfgcGAHMLcaMLuSXkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ochS0/bK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3632606A31D;
	Wed,  9 Dec 2026 11:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ochS0/bK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816234;
	b=1zIiINIIFoSwur52v3yB9VSPEIhX6TnqO4P2sZcOQrtv/UxUu0O2rfo/hE/U78WGe/Nt
	 UK9GB0cd0eMdBZR0OKK66vYrmH+Vb5QTgOwyy0b+HPJWwSvDnxqlEvrjriPwJPjTNERde
	 FQp8k+1WWfPXYx63kwnikg/fsCc06e2BpBdl3uaR4WhlH5yiyBQWjKsXAy5M/hTLw0NRS
	 /72sJMxBxbIH9locDEoHqZuuuknZ/jFFkBY/gW8faluSOGI7TXqi5jIrmVpMPo/wyeQm3
	 ipqL3RoiYtVUuYW+r51e1DFBBoRjfLCPJOgL1Kw2Gp0nbCE+tPgZ15tmwjQgi3rmtcA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816234;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2uSd304CCGj4dnSx+CZc6lEDSx3JGas288NmtRPBMh0=;
	b=YKyYrrGt7zxR5xG1Swh8Bigm3aoFjuwO38Bfu8SSkz/Cf+ji2pEvaopl0pw0Zv1zmyyK
	 2CZXNFRxtPkrrVNQtcbhZE3wd/5R5jewY+vIddK2cBy6HHKVRSsy37y2xn6axH5Whc5yb
	 pCpdtP7pO9slSK+yC5dZaJs6fD7UxoF/OFsqQfMBnXikOPwsp9k3iRAlaIgt8h01teiSN
	 nXYl+sjpJt3wxBVgjTg9XcOWk1XzQOd1Eeqvd5rM8S0lI1FPZuJ5vtXywPXUeKffT2MIC
	 Ide0PRoatyVr8LTdOgL7npiaswG9mouAfvq6zdzHHgDCyfp5tFDuyGU3Qyo7fOlNzBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B6F991F00A06;
	Wed,  9 Dec 2026 11:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816234;
	bh=2uSd304CCGj4dnSx+CZc6lEDSx3JGas288NmtRPBMh0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ochS0/bKAxxkyHV0jOZJgaeK8i9Tvrxw+mo2eJW+49HbEMQ9TcZGiNaREbJ9ebgb+
	 +ZyuLbNc6eUMBwBvLr9UlCMR80McU/wt9yIRS90Ug0rq1PsF51EM8BB2TX/15Ndwzy
	 fARbGMrTPW4t+ELkIRYfosx58OnowAIHtQPRhOXk+76U4oGP4+cmwlM+AzXZvWUL4A
	 VbxX135H/D65J0xJIV4IpeRNxhgbULgp86xBtw7dZGZMQ+Pw7eDOinWtQ/4NnmnWbc
	 1aOdW94+H++SgVakGzYX2AcFYsHvrfvEt+wPVw0NdRvaQnGT4wMvWzKbdWNeqTx01n
	 0FJpaC/lAbBxg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 471CB51886;
	Wed,  9 Dec 2026 11:37:13 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 11:37:10 +0000
Subject: [PATCH] selinux: take the inode reference before unlisting it in
 sb_finish_set_opts()
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1gZsBMfOVcSFrRmNSGdoVATx7
 nZ0+Rb/H6AchRXe2QGRN1H5hgSTZ+DHLgyM0icDFVQZKiwqzxLWHUXZowyxc1haolfvrKlNBSn
 8Rf7Ifk+b9rGubmK//E9wnhdl3tC9dgAAAA==
X-Change-ID: 20261209-selinux-isec-igrab-39227db91816
To: Paul Moore <paul@paul-moore.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Ondrej Mosnacek <omosnacek@gmail.com>
Cc: selinux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816232; l=4082;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=K523MOBclIQNvqFUV5AZ+Wsca0cy/w3i1/XXcQaL5yo=;
 b=GDS3DQGmVwpXBxYwV6ntgf6a5Qd3xWcRMdTi0j0DxAGZ+7qUnyAc3f+6X6PAthYl418O03s48
 G3pgAoyw9wJCXBLRqhGzVwvyP4HEp2s3iN2E3ABbqQpVKPqIzyz34dK
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

sb_finish_set_opts() walks the superblock's list of inodes whose labelling
was deferred. For each one it removes the isec from the list, drops
isec_lock and only then calls igrab() on the inode, which it holds no
reference to.

inode_free_security() only takes isec_lock when the isec is still on the
list. Once the loop has unlisted it, a concurrent eviction skips the lock
and the inode can be freed before igrab() runs, so igrab() reads freed
memory.

Call igrab() before list_del_init(), while isec_lock is held and the isec
is still listed. An eviction that has reached inode_free_security() then
waits for isec_lock, so the inode stays allocated, and igrab() returns
NULL for an inode that is already being freed. The lock order this adds,
isec_lock then inode->i_lock, matches the existing callers: the
security_d_instantiate() path takes isec_lock before the dcache takes
i_lock, and nothing takes isec_lock under i_lock.

btrfs had the same pattern in btrfs_destroy_delalloc_inodes(), which
syzbot reported as a slab-use-after-free in igrab().

Reproduced on 7.4-rc6 (arm64, QEMU, KASAN + PROVE_LOCKING) with a
diagnostic-only msleep() after the spin_unlock() and a tmpfs file
unlinked inside that window during the first policy load:

  BUG: KASAN: slab-use-after-free in igrab+0x24/0x250
  Write of size 4 at addr ... by task cat
   igrab
   sb_finish_set_opts
   selinux_set_mnt_opts
   delayed_superblock_init
   iterate_supers
   selinux_complete_init
   selinux_policy_commit
   sel_write_load
  Freed by task 0:
   kmem_cache_free
   shmem_free_in_core_inode
   i_callback
   rcu_core

With this change and the same delay, 40 of 40 in-window unlinks gave
no KASAN report and no lockdep splat. Without the injected delay the
window is a few instructions wide, and it is only open while a policy
is first loaded or a superblock is first initialised.

This issue was found and the fix written with AI assistance.

Fixes: c9180a57a9ab ("Security: add get, set, and cloning of superblock security information")
---
Notes for reviewers (not for the commit):
- Reachability: the window only exists while a superblock's deferred
  inode list is walked, which is the first policy load or the first
  initialisation of a superblock. Both need privilege, so I am treating
  this as an ordinary bug fix, not a security report.
- The reproducer needs a diagnostic msleep() after the spin_unlock() to
  hit the window on demand; without it I have not seen it trigger. The
  diagnostic patch and the initramfs script are available on request.
- The new nesting is isec_lock -> inode->i_lock. I found no path that
  takes isec_lock under i_lock (every security_d_instantiate() caller in
  fs/dcache.c runs before the dcache takes i_lock), and the patched run
  under PROVE_LOCKING was clean.
- Found and fixed with AI assistance, per
  Documentation/process/coding-assistants.rst.
---
 security/selinux/hooks.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5f6a81868341..3aed44c76e33 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -601,10 +601,16 @@ static int sb_finish_set_opts(struct super_block *sb)
 		struct inode_security_struct *isec =
 				list_first_entry(&sbsec->isec_head,
 					   struct inode_security_struct, list);
-		struct inode *inode = isec->inode;
+		struct inode *inode;
+
+		/*
+		 * Take the reference while isec is still listed: once it is
+		 * off the list, inode_free_security() no longer waits for
+		 * isec_lock and the inode can be freed under us.
+		 */
+		inode = igrab(isec->inode);
 		list_del_init(&isec->list);
 		spin_unlock(&sbsec->isec_lock);
-		inode = igrab(inode);
 		if (inode) {
 			if (!IS_PRIVATE(inode))
 				inode_doinit_with_dentry(inode, NULL);

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261209-selinux-isec-igrab-39227db91816

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


