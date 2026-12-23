Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056129;
	b=U7owPnt4Y+lXL8CwVsRvigizDJIpqSHPN7S/3pzI58UGrW+QBPT1C152knx2eBv5HHlz
	 htcV3sPiKCcoNIpkLHCi6I5GGkq3kEWW8jd92yX6x+dKBKEIAW1qShO4CJ1h5dEmGysPY
	 q0yly1ZLFgg9PloCMYkdEvoRpMmpc1DK/H8UeJKH8OhCT9QmyukuXD3ow/UsYMdnBI/AM
	 iDSsbyS+oyBuGXLPJ8JRr4/21MA9PysKHyRIIDdHLp8BZVtiF0sVqx0aCVswetF3EvAzf
	 BbzXP2OMmCVRG2ZPS2In12X8dUwgkbi3S2LQKhLxeeeyYJYic34OxFPsDANCFKikfJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056129;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eKhCDBkFrSUE6cYXxl750Uby2w8D4BusDo4CHj0QY+Q=;
	b=yyZXKbEU70sv3GGhRwkrUHSL/0Vr7ZGJ0D/u1y8WqfuokccQUR9SSAlIj2WM4dPwyCKp
	 ciCB0+0dbBRAvchpdehUry5mutRA4f+pDyUymfMVIWgqx5YASSMrILmvIt1tDbvKU5emq
	 nN7Ws/t20mN0M/U1nDOrn8XktveXLsRoBP5gxYekKbqkSffKk7dbztoztBwT22xeGEfGk
	 O9Mtx3z16cDo9DuVfkndSF6/hkrknjntuf3j5FPvVWTaXm8zlOfORPi/u8Im6xX7SAi/0
	 E7YpM0AS2KoEhSG3VUTIB5s4d2A73v1//muRVvXdCWA77Bxrwge5m8T+++Fm+rBbceQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0tXVAYP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017B3606A31A
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N0tXVAYP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD611F000D9
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056128;
	bh=eKhCDBkFrSUE6cYXxl750Uby2w8D4BusDo4CHj0QY+Q=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=N0tXVAYPXKelHBOfV4ezrqaG6HvrPNdlqQz8dtkozwefyWqbZd7bfnKj+gRdwPz6Z
	 5yZ2RP+NZfgpEBRX7jRlg8HyXK3AeyB7NCZWqIQs0dzdNFJUMidz+dpdAc4ozxVx2M
	 oKvQghPkb5mqr9rGOJJAufw5ZdiYlJ1TTpxdcb+IbVjBqVFx+gIKsLdeiIuDuuFWaR
	 q/CENo9L5mlVLBCrx8ZaC5qzzmbk0Ua0HDErno+uuLp+VjjudlLyEC4rAxRFEesJY3
	 yQ7a/gnjS976uZvrsru5i0YjGJGI4rQS+npdW2Akdvx06RbmVuUDTvNnk6V1VRYnX0
	 Ietn3NSVqf9KA==
Message-ID: <sashiko-outbox-286558@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 1/6] net: add get_net_ns_after() to walk
 namespaces in cookie order
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261222200147.131735-2-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
 <20261222200147.131735-2-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 20:02:08 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] net: get_net_ns_after() re-acquires ns_tree_lock in loop on
  dying netns
- [Low] nstree: ns_tree_last_id() takes raw ns_tree_root instead of
  ns_type
- [Low] nstree: ns_tree_lookup_after_rcu() omits RCU_LOCKDEP_WARN()
  check
- [Low] net: undocumented process-context requirement on new
  nstree/netns APIs
--

commit 491777749c5f1046ed704c172852117433b78324
Author: Dave Seddon <dave.seddon.ca@gmail.com>

net: add get_net_ns_after() to walk namespaces in cookie order

This commit exports ns_tree_last_id() and exposes ns_tree_lookup_after_rcu()
to look up namespaces by ID, and adds get_net_ns_after() to iterate live
network namespaces in cookie order up to a caller-supplied limit.

> diff --git a/kernel/nstree.c b/kernel/nstree.c
> index 44e07d0fa8e5d..1935ddec30116 100644
> --- a/kernel/nstree.c
> +++ b/kernel/nstree.c
> @@ -610,14 +610,23 @@ static ssize_t do_listns_userns(struct klistns *kls)
>  	return ret;
>  }
> =20
> -/*
> - * Lookup a namespace with id > ns_id in either the unified tree or a ty=
pe-specific tree.
> - * Returns the namespace with the smallest id that is > ns_id.
> - *
> - * No reference is taken. The caller must hold rcu_read_lock() and may o=
nly
> - * use the result as the starting point of an RCU list walk.
> +/* Last currently published ID in this type-specific tree. */
> +u64 ns_tree_last_id(struct ns_tree_root *root)
> +{
> +	struct list_head *head =3D &root->ns_list_head;
> +
> +	guard(ns_tree_locked_reader)();
> +	if (list_empty(head))
> +		return 0;
> +	return list_last_entry(head, struct ns_common,
> +			       ns_tree_node.ns_list_entry)->ns_id;
> +}
> +EXPORT_SYMBOL_GPL(ns_tree_last_id);

[Severity: Low]
Should ns_tree_last_id() take an int ns_type instead of a raw
struct ns_tree_root *?

Sibling public lookups (ns_tree_lookup_rcu(), ns_tree_lookup_after_rcu())
take int ns_type, while raw ns_tree_root helpers use a double-underscore
prefix wrapped by _Generic macros.

Because struct ns_tree_root is also used by ns_unified_root and
ns_owner_root, which link via ns_unified_node and ns_owner_node, passing
either would silently compute the wrong container_of offset through
ns_tree_node.ns_list_entry.

Also, net_ns_tree is the only per-type root exported to modules, so
taking int ns_type (or adding a netns helper alongside get_net_ns_after())
avoids forcing modular callers to reach directly for &net_ns_tree.

> +
> +/* Return the first namespace after ns_id. The caller holds rcu_read_loc=
k()
> + * and must acquire a reference before using the result outside RCU.
>   */
> -static struct ns_common *lookup_ns_id_after(u64 ns_id, int ns_type)
> +struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type)

[Severity: Low]
Should ns_tree_lookup_after_rcu() check rcu_read_lock_held() with
RCU_LOCKDEP_WARN() at entry?

Unlike ns_tree_lookup_rcu() and __ns_tree_adjoined_rcu(), it uses
guard(ns_tree_locked_reader)() without calling any RCU primitive
internally.  A caller that forgets rcu_read_lock() receives an
unreferenced pointer without triggering a CONFIG_PROVE_RCU warning.

[ ... ]

> diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
> index 217021eeab131..e4439c9dca268 100644
> --- a/net/core/net_namespace.c
> +++ b/net/core/net_namespace.c
> @@ -392,6 +392,35 @@ struct net *get_net_ns_by_id(const struct net *net, =
int id)
>  }
>  EXPORT_SYMBOL_GPL(get_net_ns_by_id);
> =20
> +/**
> + * get_net_ns_after - get the next live netns in cookie order
> + * @cookie: return the netns with the smallest cookie greater than this
> + * @limit: highest cookie eligible for this walk
> + *
> + * Namespaces whose refcount already dropped to zero are skipped. The ca=
ller
> + * must put_net() the result. Returns NULL when there is none, which is =
always
> + * the case without CONFIG_NET_NS.
> + */

[Severity: Low]
Should the comments on get_net_ns_after(), ns_tree_last_id(), and
ns_tree_lookup_after_rcu() document that callers must be in process
context?

All three acquire ns_tree_lock via guard(ns_tree_locked_reader)(), which
takes plain spin_lock() without disabling BH or IRQs.

Because get_net_ns_after() sits right below BH/IRQ-safe get_net_ns_by_id()
and ns_tree_lookup_after_rcu() carries an _rcu suffix like lockless
ns_tree_lookup_rcu(), calling them from softirq, hardirq, or under a
raw_spinlock_t would self-deadlock or trigger a raw lock nesting warning.

> +struct net *get_net_ns_after(u64 cookie, u64 limit)
> +{
> +	struct ns_common *ns;
> +	struct net *net =3D NULL;
> +
> +	rcu_read_lock();
> +	while ((ns =3D ns_tree_lookup_after_rcu(cookie, CLONE_NEWNET))) {
> +		if (ns->ns_id > limit)
> +			break;
> +		net =3D maybe_get_net(to_net_ns(ns));
> +		if (net)
> +			break;
> +		cookie =3D ns->ns_id;
> +	}
> +	rcu_read_unlock();
> +
> +	return net;
> +}

[Severity: Medium]
Can this loop contend heavily on the global ns_tree_lock when skipping
dying network namespaces?

Each iteration calls ns_tree_lookup_after_rcu(), which takes
read_seqlock_excl(&ns_tree_lock) and descends the rbtree from the root.
That lock is an exclusive global spinlock shared across all eight
namespace types.

Because __put_net() defers ns_tree_remove() to the single cleanup_net()
worker, a backlog of K dying namespaces causes K + 1 global spinlock
acquisitions and O(K log N) rbtree walks, directly contending with
cleanup_net() trying to unlink them.  Calls with cookie >=3D limit or
cookie =3D=3D 0 also acquire ns_tree_lock unnecessarily.

Since net_ns_tree.ns_list_head is sorted by ns_id and unlinked with
list_bidir_del_rcu(), this could return NULL early on cookie >=3D limit,
do at most one rbtree lookup (or start from ns_list_head.next when
cookie =3D=3D 0), and step forward locklessly under RCU as do_listns() does.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200147.1317=
35-1-dave.seddon.ca@gmail.com?part=3D1
