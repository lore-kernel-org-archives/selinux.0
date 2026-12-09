Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796826480;
	b=vav4hA4QIFTe/sGAhywPxZ7FH/xo13XlPHGOF2HyYbwAh9bcdvapaIflMgldQTJtyIOt
	 KVibdNPhj/+wgVYZXymncqj6TH2UABSz/KSfonW1ScbUKZksV/Krxvi8m1JHrvwmqkglH
	 KUtGuE2eqD/7CCqKzNFDtiRR5EvOsLErEiXeoz4KIPAX9z34Ke9hXLb+X6LE1wRMUYxxa
	 JN3f0ENhAoBMYto+FhlVFNxHpcuYl1WRoqsgZIwQ1RBzZRSIQ7K1JrJDLXdsiO90r08PG
	 4eIeELAnH1vWxiin8MxExgC8kHdyDnm0UOnmeCEtwgHu83IRzWDeO+Qbqc5MzR/34Pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826480;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UO6QwdvOQ4rtAYbg/t3Kx9hfRQ4BK4r3QNH+VApA0Zw=;
	b=KXg0udz3DyD+Q0SIAPOun1gNiKE2E32ljje/X4XCYB3xhindT7l4zlOunkhFQBJPOZlo
	 i9YQBUbfEma2B37NJ2cdCMowEk8c8gZPm2FW7JdCsLZemob6RJSY2LuR/Q/sRakA8d5CJ
	 qEBBbi+GY11ChN/1oqEdps/lmajzf4Y1icCufXKiOdisvALJjiRNHng9RBk97VNp1Xtv9
	 J02ZAYO1Q5sazy8CutwxZ3MPj3g9vkOeYvBkHC3bmROjRW2Nupm3Kzqk1hzQTFjfbCsnl
	 IBOzdzvW/gJb2jO0NSa1ebeKibIMxgfoPUgDLtPP6AktU66qg0fLiqMFjnXEdRRMG4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHgsN5oF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313C6606A32D;
	Wed,  9 Dec 2026 14:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jHgsN5oF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796826479;
	b=Fx8f0slA5K/lZI8U2k/l6JFQg0IltHy53sSlyrV/nPc1Wd4OOu7ACL13g02MGqI3yi1u
	 bILdU89/eSvbfIh3VZ4VnmQkmmilXPAQFagdnKCmI4/OOqg1mA2rPFujw0h4KY9Q1vKtI
	 vIWcG9lBZ2EpUAjRp/Iinv5OjkLafL5I3d8EPXH7/LuDQDcJ7sbpvfPCK40zDAUhtIFu6
	 AuGWeRrG0oJjEcvAfDeufHaG2T/ne5BMqaa2/KBMjwqELhRRR5Uz9RrwvJWuv8qTIhgGB
	 Lh5XmE8agFytpfFpGt/HOalU9LYKA5kRLq7GLNVHmddn9rh+toTn+ItUvhxm6ETD/jA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796826479;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UO6QwdvOQ4rtAYbg/t3Kx9hfRQ4BK4r3QNH+VApA0Zw=;
	b=P7sFsIbvhzhgjYi0m44wRmV/dvhRgPSNGx/uJ7bSQW3VjCZt7THMQPYn8LqBsTK4ZtPE
	 lT4pdbVRLoZpiHv7b86mcjZX1PUUwfP0Zc8cktInEeVBTUDcquMc27HnK7g1DvSRuuMyS
	 V7tQUwhT4jfAzXma+7wIGPzCPB1i4bZkcREJB8wcu+mme1QPb7iUx4hwM7ZjW0PqXCEeh
	 3tRSxPKJcLRF0x+k2q2Qlpcxa6W6ASBUiuaVtFRUN9SJor6y1reSStRW1K/WgHVTpmk3n
	 ZjfMOSL29xajFhI+PIA8MUSDplp29VfxKK8n2kB+oD3Y2N/dmMLRjCDvRdY7PL9qvtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DDF401F00936;
	Wed,  9 Dec 2026 14:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796826479;
	bh=UO6QwdvOQ4rtAYbg/t3Kx9hfRQ4BK4r3QNH+VApA0Zw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jHgsN5oFY/N5sloSoUzrGwXKH97E2/Aqc6jKbQiFhWlGVwD2yCwqz8ylqEPNVc+OK
	 m2dIaX61SCU7wwB7qh8XTZcKDsIoH6aoMg2VzdZi3VHXNSY18DGwKm1ws1RlSoehnD
	 DG4R1Y9OGgdUv0j6KSjmX9JCn3kfCSLgP1KiSuq1s7H+FjgjTB7rLWydJH77Hb93Zu
	 +kp9ATWX3y2b4ub5zExKmz9dIKxi8B1xg5Q0GEeqyhkvER2wv3u9S87HHqOmKUE8Vm
	 GXqWiULG7Ds/tuUk8HJ7mhLLjS/mVsmeCMO0YpypZS2uM2qtoujJppuJexUS3SBu2x
	 xmJmTs6svP/GQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B881519CA;
	Wed,  9 Dec 2026 14:27:58 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Wed, 09 Dec 2026 14:27:57 +0000
Subject: [PATCH v2] selinux: take the inode reference before unlisting it
 in sb_finish_set_opts()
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
Message-Id: <20261209-selinux-isec-igrab-v2-1-8758b9dfd660@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0K6dghTFMSV9zAs2jLCoILpAEIId
 xdw7/Il778/KyHPJOoSzMrTwMJts4I+BMpVpikJuFhZ6UgnqKMMhJ7c9COwkAMuvbEQZ1qnhc3
 wjIlah29Pdx736C3/sfS2Jtdtpc2oWLrWT/vrgJv392BAQIhOmMYOrXVHutbmRSLmM5EPXRv2D
 5Uvy/IFpGwD5M4AAAA=
X-Change-ID: 20261209-selinux-isec-igrab-39227db91816
To: Paul Moore <paul@paul-moore.com>, 
 Stephen Smalley <stephen.smalley.work@gmail.com>, 
 Ondrej Mosnacek <omosnacek@gmail.com>
Cc: Al Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, selinux@vger.kernel.org, 
 linux-kernel@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796826477; l=5170;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=8JZUJdVRr7IraekSwSuJzsEeGd0dCoaIqAXDxfnZtCU=;
 b=ju59JqzcnwcN3PD1r9e8J3aGvGF+EFrVy9EBq3tveIaPYbRiLHrx9Kmxnm3dnlnjTY/xtRZiA
 i7LIa0EU+dxAi1ROIjRmLuQpagRO+HHxD4AIuQNXIWEF6ATMCW989AH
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

Unlist the isec with list_del_init_careful(). inode_free_security()
checks the list with list_empty_careful() without the lock, and the
release pairs with it, so an eviction cannot see the isec as unlisted
before igrab() has finished with the inode.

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

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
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
Changes in v2:
- Add the missing Signed-off-by (Stephen Smalley, Sashiko).
- Unlist with list_del_init_careful() so the release pairs with the
  lockless list_empty_careful() in inode_free_security() (Sashiko).
- Fixes: 1da177e4c3f4. c9180a57a9ab only moved code that already
  dropped isec_lock before igrab() (Stephen Smalley).
- Cc Al Viro and Christian Brauner, as Stephen did on v1.
- Retested with the v2 code: 40 of 40 in-window unlinks, no KASAN, no
  lockdep splat; the original order still reports the igrab() UAF.
- Link to v1: https://patch.msgid.link/20261209-selinux-isec-igrab-v1-1-05173c1bbc4e@jamessawyer.co.uk
---
 security/selinux/hooks.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
index 5f6a81868341..48b27fad02d1 100644
--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -601,10 +601,18 @@ static int sb_finish_set_opts(struct super_block *sb)
 		struct inode_security_struct *isec =
 				list_first_entry(&sbsec->isec_head,
 					   struct inode_security_struct, list);
-		struct inode *inode = isec->inode;
-		list_del_init(&isec->list);
+		struct inode *inode;
+
+		/*
+		 * Take the reference while isec is still listed: once it is
+		 * off the list, inode_free_security() no longer waits for
+		 * isec_lock and the inode can be freed under us. The release
+		 * in list_del_init_careful() pairs with list_empty_careful()
+		 * there, so igrab() is done before the isec looks unlisted.
+		 */
+		inode = igrab(isec->inode);
+		list_del_init_careful(&isec->list);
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


