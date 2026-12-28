Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492043;
	b=Puo53tM/NNrJXoC1nkgBc6wTEvaq2wSA9qiPNLeomJiEjokOE085wmEDonQ1cIxFfvcj
	 KuBMFo/v/xp7ocLJ+MYI0xyn055R+8lT1F7+frV3anku/UKInW43scnCS5Xdvq7pEo0hD
	 96cl4IwNX0URFwHDb8BbtRXmg1LRAo8/ggycGdAbslbOK8M2fwbURVGMvrnZ2JZy+IkfZ
	 Tzu7sXmscSJqkOoz2caIpeG9IJHpDaNX7eEtnY15f2RujZTa3V4XGnt0TqyC7QGuEiJFs
	 4Qmci4f7f9S4f3jFS8QC2QBCSsq8bhGHKpCA5luizHrjKGCZFfK32p9pVceWy0owL6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0J3ghriOfZ+FH4lIHghMTxnxizwvZOZtKDvi8bFPnyY=;
	b=TEPX+H6n4l6DNla2PEKgHV45qqKzCpT9dZyFVrhPNilXq9hhMW+uWAmyYcXPBUCR1YKb
	 AAEBE66RL7kg6HGS9AsYCVmEYKr0ymDe+4qHxkolG9D3WgxbEspRxRQXU9XmGn77GRurt
	 jfbi0Hf9S8D03wFDpR1SfLgiKXxMUH8f+lufNc3s4Gs67ZDxraHsF0dRkfb+IY+UYRog0
	 AZs9K7tpzVg5AjZtPm7NX8lWQ9lL5PbCm7/so4tmUaN87FZUE7kAlzRTZ/bWSu9tLjxIy
	 RVJa0rj30itGqb5z8ERdPGQBSEZHyicwb8QpaFVxQDWRRAARJqOmOJ8zFp0dKhjIrEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6BntfHB;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BD82606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BD82606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6BntfHB
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c649bfee7so428042085a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492042; x=1799096842; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0J3ghriOfZ+FH4lIHghMTxnxizwvZOZtKDvi8bFPnyY=;
        b=Z6BntfHBJlH5+XiczOwrA49046XOjM8xOLMlpMlxjY0mLW9m2sYsXp8+lL0ifJpB1f
         +WURs0+7wYH3oq6SPSmS2BiJ/QU59ZAdhCXIsI+0eSVT0lMqaPvBNcCDMgthfcscdJ9D
         grotWOKMaBCnn/3tjlkeoEvIP+M3xwM5+MthMhss7YHdBcfwT7xvQsHDEojbRmg0Xd4m
         +zckseDFSXwXwWf3DqmfgXoZU5DxlUu9avoVbt+Dx7QMVPqO4PBYio6n8C7Qng7guH/w
         kQldAF8DTtph3fCFzrOFG3IWQDzSRZ83XZbH5LXG7+fYLd4anOmub7yNwXdLDnpEhL2J
         btNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492042; x=1799096842;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0J3ghriOfZ+FH4lIHghMTxnxizwvZOZtKDvi8bFPnyY=;
        b=LAAcQPukinAvcgreI1wUIs1Xt+w4xB3s0AQWRyN0Lj2bmGtuPpkbAXHL6vWmLW1VxD
         CdXaP+5emZ41W+JuNekEnAKwjhsDu0oKTtYyOyb2TxUBWkjSlRjcuVBLq+qAj+5QtWKW
         KVAOEauv8lv9XYWX/pNsEEs4Qp511D9JMCkTzabkwR8nyYZdm/4ZvEihPpXXIi8eptaS
         ZzFsidToO8hRMCOdadMwXr/sYcPfXWl1d7C7H235MBQbpLGvlF3R/ngx6vtDLReNz4jo
         6M9434l1NL+MPFj1uTUhQ6tSKaW/DO3lEXDHxkszt42NSaaCYNAKxBMnf2iGMygUL8TD
         iwRQ==
X-Gm-Message-State: AB4q+uGTadb2P60IMaEgdm5VTxVr1H7TkSuK2kRDreEQHrsrjgZaGyOB
	8kMJwLrHTw464Q19F1BsfTDyPbAyDRlYR+Ibn8yjqpJcb5uq7Ai0OcyDh2DFi4id
X-Gm-Gg: AZFdTZfuCUn7FBGFkSb/ZwBPhsCLv/caIzI168vYH+6mnBACLqjblPkC3ZwvmXH58pJ
	TGUW23SluVvi1PUKJ4W18ezJ899nQKZqXewghmeXQYE6Cr8dXhel+CpSt5FcyG23vYeN/evat5s
	lIJ4dk0Xu69giGmFbTYO9eGbiTvGr5mCUMnSpAWCKW9zhk7IE9sXa/T7Fenk9/6V/ryHKV3ONdq
	WDpujea0mbaYCqlDwpd4H80ZWWAz5FuemeTAHSyvuAxxLRWAsKPoXKohVVB/3AqzGBCzlu1OTQQ
	9AdkQHzBpugycd991zwwwvsTdK8J7DHaZb3F1rOzlu0cf33qfwy8ckxZyL5gLhf1FgvF8qhYGYU
	m7irRArm09Koujg49F6VfTKzkt66MNufycydvtRNFH6wHQM9I/NJI03cx3YfwCGe7JekIBTrwVu
	a1o3k9+gjaqyT3TEmki9v565THxo04ZFncw1EVXwsGVI3FVJzOxp+op5w0QPCNecD9eLzsUNWqE
	czqwpBpYOjnXD0+vRpKpMniO4PFc4WXbZnCtuiqvksjejXRmuzQiOAsJTi5IxxvuJhNt45tJhcg
	Ds/Uc9TKpft61W++YV3c1kk8Sl6ylK8n/vAM5lh3yit/qhyoAL1DbXM7eV/soKsiXrJOpIHv2af
	ylIZNshnmn+tcqkN7IEQ86UWwvEgpgVgF2t9rzF9CLU0hu8BeTAup9BBx7X+o+1mMIhQUoiisR7
	NeMRybiEAQFBVTf7BNGQnQtPS/20XSlHVdzMeKYZWumds+lbKs1RbMpFul27KM4IvUDidL
X-Received: by 2002:a05:620a:199f:b0:956:e992:c3ab with SMTP id af79cd13be357-956e992c408mr3399397285a.1.1798492041829;
        Mon, 28 Dec 2026 13:07:21 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:21 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 020/423] libsemanage: genhomedircon: skip a login whose home is moved elsewhere
Date: Mon, 28 Dec 2026 15:59:31 -0500
Message-ID: <20261228210648.3758819-20-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

Since ad8a9f07d359 get_home_dirs() takes no home root from a home that a
path substitution rule moves out of its tree, e.g. after

    semanage fcontext -a -e /opt/acme/www /home/webdev

so that such a home "is labeled as its target is". That only holds for
a user without a login mapping. For a login with a mapping of its own,
or a member of a mapped group, add_user() writes the HOME_DIR entries
for the substituted home, whatever it is. With webdev mapped to staff_u,
file_contexts.homedirs gets

    /opt/acme/www/.+    staff_u:object_r:user_home_t:s0
    /opt/acme/www   -d  staff_u:object_r:user_home_dir_t:s0

which come after the entries of the policy for /opt/acme/www, so that
the directory itself, and not only /home/webdev, is looked up and
relabeled as the home of a user.

Tell in add_user() whether the home was moved the way get_home_dirs()
does: its substituted path is neither in the directory that the passwd
entry puts the home in, nor where the rules put the other homes of that
directory. Skip the login then, with a warning, as is done for a login
whose home is or holds a home root, unless the rule puts the home into
a home root, where it is a home like the others there:

    semanage fcontext -a -e /home/alice /data/alice

still gives alice, with the home /data/alice, the entries of her own
user for /home/alice. A home that follows the rule for its tree, or
that its rule keeps in its passwd directory, is not moved and is
handled as before.

The login gets no other entries of its own either, such as
/run/user/%{USERID}; they are those of the default user then.

tree_home() is the part of tree_home_root() that finds where the rules
put the other homes of a directory.

test-genhomedircon-user-home has the cases. Two of its cases had a home
moved to /root without any home root and expected the entries for it;
they now expect the login to be skipped.

Fixes: ff54a2d3cdca ("libsemanage/genhomedircon: apply path substitution rules to home directories")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               | 107 ++++++++++++++++--
 .../regression/test_genhomedircon_user_home.c |  47 +++++++-
 2 files changed, 145 insertions(+), 9 deletions(-)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index e65273611eb4..39d61a2e1ae1 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -553,18 +553,16 @@ static bool parse_uid_config(const char *file, const char *key, const char *sep,
 	return false;
 }
 
-/* Find the home root that a substitution rule gives the tree holding
+/* Find where the substitution rules put the homes of the tree holding
  * the home directory home: canonicalize the home of a user without a
  * rule of their own in the same parent directory, as
- * canonicalize_homedir_list() does, and strip the user name.  Sets
- * *root to NULL if home_to_root() rejects the result.  Returns 0 on
- * success, -1 on error. */
-static int tree_home_root(genhomedircon_settings_t *s, const char *home,
-			  char **root)
+ * canonicalize_homedir_list() does.  Returns 0 on success, -1 on
+ * error. */
+static int tree_home(genhomedircon_settings_t *s, const char *home, char **out)
 {
 	char *parent = NULL, *other = NULL, *canonical = NULL;
 
-	*root = NULL;
+	*out = NULL;
 	parent = strdup(home);
 	if (!parent)
 		return -1;
@@ -583,6 +581,23 @@ static int tree_home_root(genhomedircon_settings_t *s, const char *home,
 		free(other);
 		other = canonical;
 	}
+	*out = other;
+	return 0;
+}
+
+/* Find the home root that a substitution rule gives the tree holding
+ * the home directory home: the home of another user of the tree, see
+ * tree_home(), without the user name.  Sets *root to NULL if
+ * home_to_root() rejects the result.  Returns 0 on success, -1 on
+ * error. */
+static int tree_home_root(genhomedircon_settings_t *s, const char *home,
+			  char **root)
+{
+	char *other = NULL;
+
+	*root = NULL;
+	if (tree_home(s, home, &other) < 0)
+		return -1;
 	if (!home_to_root(other)) {
 		free(other);
 		return 0;
@@ -591,6 +606,40 @@ static int tree_home_root(genhomedircon_settings_t *s, const char *home,
 	return 0;
 }
 
+/* The length of the name of the directory that holds path, without
+ * trailing slashes; 1 for the root directory. */
+static size_t parent_len(const char *path)
+{
+	const char *slash = strrchr(path, '/');
+	size_t len = slash ? (size_t)(slash - path) : 0;
+
+	while (len > 1 && path[len - 1] == '/')
+		len--;
+	return len ? len : 1;
+}
+
+/* Tell whether a substitution rule moves the home directory home of a
+ * passwd entry out of the tree that holds it: its substituted path
+ * canonical is then neither in the directory that the passwd entry
+ * puts the home in, nor where the rules put the other homes of that
+ * directory.  get_home_dirs() takes no home root from such a home.
+ * Returns 1 if so, 0 if not, -1 on error. */
+static int home_moved(genhomedircon_settings_t *s, const char *home,
+		      const char *canonical)
+{
+	const size_t len = parent_len(canonical);
+	char *other = NULL;
+	int moved;
+
+	if (len == parent_len(home) && !strncmp(canonical, home, len))
+		return 0;
+	if (tree_home(s, home, &other) < 0)
+		return -1;
+	moved = len != parent_len(other) || strncmp(canonical, other, len);
+	free(other);
+	return moved;
+}
+
 static int get_home_dirs(genhomedircon_settings_t *s, semanage_list_t **out)
 {
 	semanage_list_t *homedir_list = NULL;
@@ -1378,6 +1427,23 @@ static const char *home_root_within(const semanage_list_t *roots,
 	return found;
 }
 
+/* Return whether the directory dir lies in a home root, not deeper. */
+static bool in_home_root(const semanage_list_t *roots, const char *dir)
+{
+	const size_t len = parent_len(dir);
+
+	for (; roots; roots = roots->next) {
+		const char *root = roots->data;
+		size_t rlen = strlen(root);
+
+		while (rlen > 1 && root[rlen - 1] == '/')
+			rlen--;
+		if (rlen == len && !strncmp(dir, root, len))
+			return true;
+	}
+	return false;
+}
+
 static int add_user(genhomedircon_settings_t *s,
 		    genhomedircon_user_entry_t **head, semanage_user_t *user,
 		    const char *name, const char *sename, const char *selogin)
@@ -1550,6 +1616,33 @@ retry:
 		goto cleanup;
 	}
 
+	if (canonical_home) {
+		int moved = home_moved(s, pwent->pw_dir, canonical_home);
+
+		if (moved < 0) {
+			free(canonical_home);
+			retval = STATUS_ERR;
+			goto cleanup;
+		}
+		if (moved && !in_home_root(s->home_roots, canonical_home)) {
+			/*
+			 * A rule for this one home makes it equivalent to a
+			 * directory elsewhere that is no home, and whose
+			 * parent get_home_dirs() does not take for a home
+			 * root.  That directory is labeled by the entries
+			 * for it, and so is this home: entries for the home
+			 * of the user would take their place, also for the
+			 * directory itself.
+			 */
+			WARN(s->h_semanage,
+			     "user %s has the home directory \"%s\", which is equivalent to %s outside of the home roots and is labeled as that directory is, ignoring",
+			     name, pwent->pw_dir, canonical_home);
+			free(canonical_home);
+			retval = STATUS_SUCCESS;
+			goto cleanup;
+		}
+	}
+
 	retval = push_user_entry(head, true, name, uid, gid, sename, prefix,
 				 home, level, selogin, homedir_role);
 	free(canonical_home);
diff --git a/libsemanage/tests/regression/test_genhomedircon_user_home.c b/libsemanage/tests/regression/test_genhomedircon_user_home.c
index a245f1193539..fd1587473212 100644
--- a/libsemanage/tests/regression/test_genhomedircon_user_home.c
+++ b/libsemanage/tests/regression/test_genhomedircon_user_home.c
@@ -116,8 +116,6 @@ int main(void)
 		{ "/srv/alice", "/srv /home\n", "", "/root", "/home/alice" },
 		{ "/srv/alice", "/srv /middle\n", "/middle /home\n", "",
 		  "/home/alice" },
-		{ "/data/root", "", "/data/root /root\n", "", "/root" },
-		{ "/data/root", "", "/data/root /root/\n", "", "/root" },
 		/* the home is ignored before the substitution */
 		{ "/data/root", "", "/data/root /home/root\n", "/data/root",
 		  NULL },
@@ -174,6 +172,51 @@ int main(void)
 		{ "/home/corp", "", "/home;/home/corp", "/home/corp" },
 		/* the root directory as a home root */
 		{ "/home", "", "/;/home", "/home" },
+		/*
+		 * A rule moves this one home out of its tree, to a directory
+		 * that is no home: it is labeled as that directory is.
+		 */
+		{ "/home/webdev", "/home/webdev /opt/acme/www\n", "/home",
+		  NULL },
+		{ "/home/webdev", "/home/webdev /opt/acme/www/\n", "/home",
+		  NULL },
+		{ "/home/webdev", "/home/webdev /opt/acme/www\n", "", NULL },
+		{ "/home/webdev", "/home/webdev /opt/acme/www\n", "/home;/opt",
+		  NULL },
+		{ "/home/webdev", "/home/webdev /opt/acme/www\n",
+		  "/home;/opt/acme/www", NULL },
+		{ "/home/webdev", "/home/webdev /www\n", "/home", NULL },
+		{ "/webdev", "/webdev /opt/acme/www\n", "/home", NULL },
+		{ "/data/root", "/data/root /root\n", "", NULL },
+		{ "/data/root", "/data/root /root/\n", "/home", NULL },
+		{ "/srv/alice", "/srv /canonical\n/srv/alice /special/alice\n",
+		  "/canonical", NULL },
+		{ "/srv/team/alice", "/srv/*/alice /opt/acme/www\n",
+		  "/srv/team", NULL },
+		/* ... or deeper in a home root than a home is */
+		{ "/data/alice", "/data/alice /home/bob/www\n", "/home", NULL },
+		/* ... but it is a home if it is put into a home root */
+		{ "/data/alice", "/data/alice /home/alice\n", "/home",
+		  "/home/alice" },
+		{ "/data/alice", "/data/alice /home/alice\n", "/data;/home/",
+		  "/home/alice" },
+		{ "/home/webdev", "/home/webdev /opt/acme/www\n",
+		  "/home;/opt/acme", "/opt/acme/www" },
+		{ "/webdev", "/webdev /www\n", "/", "/www" },
+		/* a home that follows the rule for its tree is not moved */
+		{ "/srv/alice", "/srv /canonical\n", "", "/canonical/alice" },
+		{ "/srv/alice", "/srv /canonical/\n", "", "/canonical//alice" },
+		{ "/srv/team/alice", "/srv/* /canonical\n", "",
+		  "/canonical/alice" },
+		{ "/srv/alice",
+		  "/srv /canonical\n/srv/alice /canonical/other\n", "",
+		  "/canonical/other" },
+		{ "/srv/alice", "/srv /\n", "", "/alice" },
+		/* ... nor is one that its rule keeps in the passwd directory */
+		{ "/srv/alice", "/srv /canonical\n/srv/alice /srv/special\n",
+		  "", "/srv/special" },
+		{ "/srv/alice", "/srv/alice /srv/special\n", "",
+		  "/srv/special" },
 	};
 	semanage_handle_t sh = { 0 };
 	semanage_user_t *user = NULL;
-- 
2.56.1

