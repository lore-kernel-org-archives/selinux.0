Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492122;
	b=QcMYMbYcVhX7L8qeYRNo8JEUMQjFa9FJPmHJAVKddPj1ZZWfPXqXHZgFpiW7wVXxs9QK
	 WQdyo5LDZxCpKMY/gw0FJ9zhf/kYMEpvoCQKEJhxC9xhuusn5xoiJ79xdRFwzQaOjtzjt
	 JYjhilAOfRo3blUUklxvfGBKgzlclpizK+rWHI3qZUtbz+r40SHFTzVC/Qz4bZJkxPjTY
	 fKoUh2HgdW/R19XnCl5B279XI5m2HJ3wSMlobeTeD3SLId/yrnwBWCbz6ILiuQoc5Zf6Z
	 Nc/Flm2VSWlWjUYxf3LlNGhd+X9kAAPyVEOeUztnAOW5YN29/gtinplWzVm0ixy2/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yzsZkfqrndVvn9ckQdGGHLLxZ0NPBkrfxJkfifoH/aY=;
	b=OtvLMCsVIXE9ieKUGHH47w0FKU+LaQ8em8/O6wXMbtjsIV4y4z+W+Tct7W6D6SieMKGr
	 C1Qmi9QH7mFgq++rXtKlI4jsuqQ8SF39pB6ubsbzWcjOthCQcoBDrVJeel1GJBWN5UKv+
	 4CRQWNa77vAyAV75OvomqBgkwpW7ij4bxxfHnXjbbAqm0Khh7cFVb5WWx4yHvBlakaPE3
	 w7DE6MTVpZRO0mcfb7kzNwZy6WhnqBbxTTPXJPEqCNr/bPFxmv+E8x+vxxqEgqwyZR7la
	 lN1cSHApl8CE2J/oK0ROuqc+5eACnxkQnTwvpKCdR0TqCagq9WoKWf3CoZxq40nYSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbCunHQW;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84E18606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84E18606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jbCunHQW
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-95157d59e0cso623445685a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492121; x=1799096921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yzsZkfqrndVvn9ckQdGGHLLxZ0NPBkrfxJkfifoH/aY=;
        b=jbCunHQWZhTmcBQVkOWwEzwq9hizEeKsdf1T2SfO4aWyAlXcATo07AqaAg8WDQ+YV4
         6StnEm3m3cENZuwhJ0rcoDcRtiTqIfpuKTnYWvcwGFauCX/CwF4+R7s8g/DT3vBYxiwM
         VJN4L3T0UPXodb941e8Flw1JwSpTRUkoFtwUPiU078cfqFZlNws9JzzicKgJuvADuJL0
         VWknS71naBSjsh007Hmz8t6RpfO3Bn8B5g0ldRZUdqn75bevdpMQIFOKxXSi9lEV+YKF
         jL9u3DvDT63kn4qyKuZ/pevwhstc6zMOioYAjoyyu+sCRv+Mjw1924fWEx9k+XRgTjg4
         vI3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492121; x=1799096921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yzsZkfqrndVvn9ckQdGGHLLxZ0NPBkrfxJkfifoH/aY=;
        b=Ty2drADPwrWnLEOdbqbnJj7HDxRCbHMKpZygzGNyUk2EissS+EVWdboFBQiBWiSr5a
         bpquT/DjL/OhRYp1RMrwVQQ7Zowxcfq/eZerL8ROcvsuBYg5jsIQaZcpNnRjIEPM0xwc
         F2xzrKRNAdhigFHRciiFKgSwDv6s117DYeVOwO9/fU0i1TdIosz3XtmyvN3NCck8tdMq
         ZFMnAVruhRimGXwp2LESXViZ4iBNYgjqu+sh2uiwCHr0zA9PFsCyoSnYhBAdgdNMmOgx
         nIy/Qb1jMDsJwOFTHNXJ5vp8HNH7U8FzL/dPzSYnuSlSEqXTFiHczEYgroZTvgp4YdZX
         rdhw==
X-Gm-Message-State: AB4q+uFfRUsIW4JUufhSiu8ELGmkdxMDz72o0n4Zj5CxHGWIfcHDBt1A
	WqSj/nstvgAodu8Wap/tZ/eJHwcntS87EzyCYK2cyzzDRjkM4udWBczQY850s0mL
X-Gm-Gg: AZFdTZcqqe6JngGA1Y3Y5tOuIyFWaZDNR4Sh0epKj/bKC2RFAhRa2mRYCaTM205BH3P
	0TVUWRZtaofG2WnaVtLY0EAwP0E8RRH8ho3Ucq89BYYv7hqU98iFxch6Ukg7n9cPi/nRJViTO7z
	dbrH1RgVcIMEZxTzVzpcgs63/L0K6fPKwtM5Sy5q8AcuWcmc46mf636PfGU/Vi9YaJECINkjrVz
	JCe2Csm4ljiAcJ07UzYo+WdF5O4FE/7L48aMPjGsWsMKfPe+9d0NDLv58RtklQRwDoY2OdqKSSH
	7uojLqBJqhLz+nccRmrDk+6jmaA+XayYNTFrVu1ZT1TQ5bHeBj/j0YTCoCHSQ6xgearZNi384Pv
	hHCrfuFoGsmLwfd7/xq7AIwUy4b4eUNDG+U9Jomj/E0gwbUwhoThHQTYk8ptA/HqIxQZ7e8ivUT
	NudUhiRCogLYWGrqx157RUBidgPahkzB7WciyFadfYc2WcdOfT0StX93KK7FJuFdmN+jPo0cxwn
	rBD6B3kWeMC7IzBUXK/Qv2ALWazI1dBTx7WmuWwztGYz4jHohMirF45TXzwxX19hB9S0CtRoe7Y
	BawYQtkoH3TfGHfufdTH/rOl27SaRV0Ey9Pi7prQJMWz7R0daLZ8VNoxeUZiRALOXTqLzHrBE/B
	IaaU6sWi8LoBOV/Zf+sEwO9rjkEk/tKwoXxfF+Egvv6bbaHhXCvjQH0udckl4EiGTDDD0Vm2udT
	SptTo8vu0acFvoSywHeI9XBBAfX8JFzUuaarO6RKWjKYTnD5GENhEvL7niaMaPziiXgtBL
X-Received: by 2002:a05:620a:3708:b0:964:2580:4fa with SMTP id af79cd13be357-964258009b5mr817993785a.27.1798492121541;
        Mon, 28 Dec 2026 13:08:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 153/423] dbus: name the action in the polkit message for change_default_mode
Date: Mon, 28 Dec 2026 16:01:44 -0500
Message-ID: <20261228210648.3758819-153-stephen.smalley.work@gmail.com>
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

When a user is asked to authenticate for changing the default
enforcing mode, the dialog says

    System policy prevents change_default_policy access to SELinux

which is the message of another action.  Name change_default_mode.

Fixes: e103c5b2ee8d ("dbus: Fix name of polkit function")
Reference: ANT-2026-JXD9KVNO
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 dbus/Makefile                    |  1 +
 dbus/org.selinux.policy          |  2 +-
 dbus/tests/test_polkit_policy.py | 33 ++++++++++++++++++++++++++++++++
 3 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 dbus/tests/test_polkit_policy.py

diff --git a/dbus/Makefile b/dbus/Makefile
index 1733078453cd..27731135c81b 100644
--- a/dbus/Makefile
+++ b/dbus/Makefile
@@ -20,3 +20,4 @@ relabel:
 test:
 	@$(PYTHON) tests/test_change_default_policy.py -v
 	@$(PYTHON) tests/test_config_fallback.py -v
+	@$(PYTHON) tests/test_polkit_policy.py -v
diff --git a/dbus/org.selinux.policy b/dbus/org.selinux.policy
index 9772127b1ef6..066a288814ce 100644
--- a/dbus/org.selinux.policy
+++ b/dbus/org.selinux.policy
@@ -72,7 +72,7 @@
     </action>
     <action id="org.selinux.change_default_mode">
         <description>Change SELinux default enforcing mode</description>
-        <message>System policy prevents change_default_policy access to SELinux</message>
+        <message>System policy prevents change_default_mode access to SELinux</message>
         <defaults>
           <allow_any>no</allow_any>
           <allow_inactive>no</allow_inactive>
diff --git a/dbus/tests/test_polkit_policy.py b/dbus/tests/test_polkit_policy.py
new file mode 100644
index 000000000000..472f89b7a93c
--- /dev/null
+++ b/dbus/tests/test_polkit_policy.py
@@ -0,0 +1,33 @@
+import os
+import unittest
+import xml.etree.ElementTree as ET
+
+POLICY = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "org.selinux.policy")
+
+
+class PolkitPolicyTests(unittest.TestCase):
+
+    def setUp(self):
+        # the <message> of an action is the text of polkit's authentication dialog
+        self.messages = {action.get("id").rsplit(".", 1)[1]: action.findtext("message")
+                         for action in ET.parse(POLICY).getroot().findall("action")}
+
+    def test_change_default_mode_message(self):
+        "Verify that the message of change_default_mode names that action"
+        self.assertIn("change_default_mode", self.messages["change_default_mode"].split())
+
+    def test_message_does_not_name_other_action(self):
+        "Verify that the message of an action names no other action"
+        for name, message in self.messages.items():
+            for other in self.messages:
+                if other != name:
+                    self.assertNotIn(other, message.split(), "in the message of %s" % name)
+
+    def test_messages_are_unique(self):
+        "Verify that each action has a message of its own"
+        messages = list(self.messages.values())
+        self.assertEqual(sorted(set(messages)), sorted(messages))
+
+
+if __name__ == "__main__":
+    unittest.main()
-- 
2.56.1

