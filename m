Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836086;
	b=dXLTpeCA9lPBo1iYBoBp1s3j1LWCSg/IzSB/BW0aJLN99bYgSZsKszHOGWZFwnr0yJtM
	 Tx9nZXHBDT4x2xVXBQISV61Ryjt68h5Pui09IfCCbhN/nNnwui5k3xH0W0rC4zDd0p6ns
	 RINq3xUvalZfnRMi1kws6G+ByrefvlRgJHiHV+r6mgUFKE7iGaGfvsCtaGPFTmFbvOkg/
	 GiIxVMW0uJHmno/lstXem72U7izvKZgqgg6eIVfIZWh2N7fDxa0RbLAX04l+ZbjZ/CkGA
	 T0JCTPhFdplnvHJZ8dbgv0/SvBEBpq2lrTqbjUveBFgQIJ77G111ZlKQj4qk7ILqSlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
	b=HNPdQ2zBqUT4gvP7kztXLV0XjF9rThwc3t547cM5OdDkg/ZPQsZyBig3mH53HT/0KYes
	 uLa99Rm425TZ98vGL8orxANELrrAiMuqauFI7uNymGmwwaPKIQHDkCCmvOKoFC6wZgt5W
	 WsLVmkvx9ZBIofg4F96yfGmxrOEbnx6IFJj2AIJI13GaeylQ+c6oQXrL4gvR2ieNU4GV3
	 C1mTDt736vw3vdwhjPD/couMvih420IEcZyjc7sqdPSXnKqpTh2sD4VEoT2AaIPg6J7W2
	 uKR89oY0bxTqmkNhoQkeL/f92TsjveCug44sEQC68cJuLSQ0LAbr/cWpXy1CvIcoX0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=t5DIysma;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87616606A683
	for <ceph-devel@vger.kernel.org>; Fri,  1 Jan 2027 20:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87616606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=t5DIysma
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-924912b2c25so78718776d6.2
        for <ceph-devel@vger.kernel.org>; Fri, 01 Jan 2027 12:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798836084; x=1799440884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
        b=t5DIysmaWRGNsnAuz9Q7dqFavXU+zzPyhem9Eg2dGMJcOLnGWrgrquMfbeXIICDHKI
         tV+xmBXkbtpz0/9IDIUMTPjqF/d4+Q7tdJWD8rFVphIEKmSkpTQLKUbWtUccwXtY/nyy
         kQ29Fvb9h1IG7Zz5tKHEHQaur3xpNKI3FYhinO9SodrfB9hpnl/KZeHGU+2Sv5zcBGyO
         CTPJjGPjY/FX2CDwnEl/lUDhX4IIxCJbdw4xSXcYY7TJd1DCQjF3QnzA40IXNHMaC5l5
         qr9vpzG/kecLiON9bNHPqdwYrZdFio48M5BEAWzhebK5JUEirZt3TzY61mz81SIQiYVa
         M7yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836084; x=1799440884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afAhEZDGyaSdxT7UkaNvv+hr5BKuRkz+55lbsrvvhNw=;
        b=mvVFWE9xaCmnDEpmJsZuJWX1/GBygOCOA6F3JgET+3fDlJusWEJNjbzTZ9ZkW5W0rs
         cvKFJbiE1TbF+b0mXKxVOnQ6SYVvnSQB/9xM5sfIhKUBRD9Xs1nfbvIPNiMj152h12B3
         EVMzKgw2qpQvnQo5UdEOMwse7vLfo2kLYnnFG1pkDgOYNvyRodY7Gx8yHOa0kLHf3jpO
         hqlud/Fo+1GJxGOWns6VNF0rK85ov9nyYjg0HgVbWlHE59kB52AFHdOAk357vXInpfE7
         V+F90KTwei/quKXfrHNnZnQZWAQEN9tqx3pAXSbyqe754N8Aii5gElHALti5NrX26F53
         3Cqg==
X-Forwarded-Encrypted: i=1; AL+hErH+VS0TR+U5Vo1wW8e/G4aVbTTxUwSlZNgCcF29lCeD7WpxshpNp3Vpn+XZrwaX0L8/WuaK9WxT8qEC@vger.kernel.org
X-Gm-Message-State: AB4q+uFY3CTjsFtlU5IyKXSa9AQFe807qPYHyejHniLr7hkdypxKJ5AX
	im/JMozese41GT9xEE6W4p4lzg4uEoBkXFfnyC6E7CPFtFydBGKQAVJz6ZPkmmHU1dc=
X-Gm-Gg: AZFdTZee/cCARK7jy1ICR0YDjrICX0W2fy3Y3rBRVXg/qbCYUgexPlpv1SVY9b/e8Xo
	XG0x6HJlVv+vBZSGPO9+i0LPu9iefstL/goRvNCdlw3ARORnWuiCFZWWXMDVbxxmmoCbCjtB1If
	f9R98yq8W/aKZ3DAy9muq7PFx6iSqjSQfR0kcN/rklZ185d/mQ4dNJgjatKHYVPujv7eW4dIuv6
	LpbzVMMVrYYYvSBojWKXtICzHGEpOJ4HH6CHMo8xn2d9jGn1+yrVjTcw9ERgpBEaODM5Y8jYHZ7
	nGSMkx5ZZjjtF2TZw7AOvbJWt5J5SR/h1wqgGXWrzNbtvydpgqG4T8TICt3P9FNKbaJeITFxieP
	NqWSj7SVTGaZ2Glj/9vwY2F6FyDPuAWgFi/DkIqJeBNhYjeWSZEqavRs6opUcxoGd07XB+ygXso
	6sS0Dq56voqF0J2dCutAmqgTqfAcm7Aym9KCZ6+SSKCN8Fj8mk8B5ErZZVOpBPbxAe3TN2W82OK
	XUt0XXqU1uGgYVdZykACWD5u5+J1eE6+sqD3sDP7uCxVDK7xmDQRTQ1g2JLrLjX2Z055ZAMgiXR
	l8AFyWBoUi8u7eULCPH44L/T3Z/OdAgZ8YFXTB49QJGJJ/reaKcxt45T0om6Zaw8tzrX22RgEPp
	VnhJyy1gAVxdbD4WReQyeME/CpNl6cEL0vg9oimLT
X-Received: by 2002:a05:6214:62d:b0:924:9eec:645c with SMTP id 6a1803df08f44-9249fb797d4mr610787676d6.3.1798836084395;
        Fri, 01 Jan 2027 12:41:24 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660132145sm204523166d6.33.2027.01.01.12.41.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:41:24 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] libceph: reject service tickets without an AUTH session key
Date: Fri,  1 Jan 2027 15:41:23 -0500
Message-ID: <20270101204123.16746-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

An msgr1 monitor peer can answer the first authentication with a
session-key reply that has no AUTH ticket, or with an early principal
session-key reply. ceph_x_handle_reply() then accepts service tickets
decoded with an empty NONE key.

Require that the client has an AUTH ticket after the session-key reply
and a nonempty AUTH session key for the principal reply.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: ec0994e48ea2 ("ceph: add support for auth_x authentication protocol")
Fixes: 285ea34fc876 ("libceph, ceph: incorporate nautilus cephx changes")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f69035c81d74, arm64 QEMU/KASAN, fake msgr1 monitor:
both bad replies installed a NONE-key OSD ticket before the fix, none
after.

A reproducer is available on request.

 net/ceph/auth_x.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/ceph/auth_x.c b/net/ceph/auth_x.c
index 14371fa233ba0..5f62945f4dd84 100644
--- a/net/ceph/auth_x.c
+++ b/net/ceph/auth_x.c
@@ -679,6 +679,12 @@ static int handle_auth_session_key(struct ceph_auth_client *ac, u64 global_id,
 	if (ret)
 		return ret;
 
+	th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
+	if (IS_ERR(th))
+		return PTR_ERR(th);
+	if (!th->have_key)
+		return -EINVAL;
+
 	ceph_auth_set_global_id(ac, global_id);
 	if (*p == end) {
 		/* pre-nautilus (or didn't request service tickets!) */
@@ -686,10 +692,6 @@ static int handle_auth_session_key(struct ceph_auth_client *ac, u64 global_id,
 		return 0;
 	}
 
-	th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
-	if (IS_ERR(th))
-		return PTR_ERR(th);
-
 	if (session_key) {
 		memcpy(session_key, th->session_key.key, th->session_key.len);
 		*session_key_len = th->session_key.len;
@@ -775,6 +777,8 @@ static int ceph_x_handle_reply(struct ceph_auth_client *ac, u64 global_id,
 		th = get_ticket_handler(ac, CEPH_ENTITY_TYPE_AUTH);
 		if (IS_ERR(th))
 			return PTR_ERR(th);
+		if (!th->session_key.len)
+			return -EINVAL;
 
 		/* service tickets */
 		ret = ceph_x_proc_ticket_reply(ac, &th->session_key, &p, end);
