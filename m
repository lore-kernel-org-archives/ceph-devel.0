Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.208.135.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372739;
	b=IEghhlzDx/yeU/Xi6sH2f+D/PHBWM1lbkpoxmEBg1xpO3/mrUcTLAnuZrvfYTv0yFW7i
	 qWP4VcxcJ1L0UYkBJ1qLxfEa7hyRagFw/qPhx6wQwANgfZgOcY1IbU7oIMk6A0xDzhxVp
	 IPdu8QwYcW7T0699BAk7XuKWUds47C671mN16WBkJIxE0lbbSpQp0XzBKMsAR6IBhfrcC
	 qK4xvo03JE2CMTu7mFy8Te2g5Nh7O2LRwvp9mpylOZDp2OrbQ8ii9ljWiZE87YuzrW6pM
	 RCBIUwOUKMjB6Cg23AasBDkBI6urows4iAByAHV6DYBF7vWrXIUQOrQFXZYjgJNhNGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372739;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=JkJMzcwgR7GKs2WLHGC2VuQsKPnJKR7vHmDj5/ARYTg=;
	b=ePNUUaMtUW01OFC9PSvzw4BW2g8gvBWmhO2QnNR7XNYCsHu8A+zIKfvYF/PwErmZoFnN
	 HYVvFzEYqeqdH8y9u/jZjvEBmZGtR876pG7Pmdr7U8G2ngh/I6hgC4Q8iFcxaCxFd3U+o
	 XoUSLyuAhzHt9ayIZGYsW1Qridnt2eqZHF6qD1hh1oE3mbhJjOvoGgVQjyGV6CPKkpjpc
	 Qq/ljUiYlkqIu3gLx8onPdk1p/93qf1frexknAmZ7AyHzGq984Is5wo1zaU3xw0OJ+o6P
	 X3xcxXS9yEf+1WAkLnzzXQqZnWq3L2wbaymv9n2CjZHfZzE++OWYxsUeu6YMBaPPFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuaishou.com;
	spf=pass smtp.mailfrom=kuaishou.com;
	dkim=pass header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=BzaCDj4K;
	arc=none smtp.remote-ip=203.208.135.72
Received: from bjy-spam.kuaishou.com (bjy-spam.kuaishou.com [203.208.135.72])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B314D606A32C
	for <ceph-devel@vger.kernel.org>; Fri,  4 Dec 2026 08:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B314D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=BzaCDj4K
Received: from xm-spam01.kuaishou.com (unknown [172.28.128.161])
	by bjy-spam.kuaishou.com (Postfix) with ESMTP id 8B7AE2C000AC5;
	Fri, 04 Dec 2026 16:25:37 +0800 (CST)
Received: from bjm7-pm-mail11.kuaishou.com (unknown [172.28.1.93])
	by xm-spam01.kuaishou.com (Postfix) with ESMTPS id 4jgl1N33pGz9v3PX;
	Fri,  4 Dec 2026 16:25:28 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; d=kuaishou.com; s=dkim; c=relaxed/relaxed;
	t=1796372720; h=from:subject:to:date:message-id;
	bh=JkJMzcwgR7GKs2WLHGC2VuQsKPnJKR7vHmDj5/ARYTg=;
	b=BzaCDj4KRXemiHUvgygy0BoSJrFN9TKPNxiPP9Dwr1qyoLVlW7Dc+uxKjQ+1Jk8M6Y1JilE8QL/
	zPu6zgg9XyEK1oofbdg4U1fxfNMKCTn6zu0aOMN9Kj6IRM6u3+J/HAcnguHDgMGOhS3ZCKciKGyf6
	4h/2IBN+r7giOsNmlsg=
Received: from devbox (172.28.1.32) by bjm7-pm-mail11.kuaishou.com
 (172.28.1.93) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1118.20; Fri, 4 Dec
 2026 16:25:20 +0800
From: Yiming Zhu <zhuyiming@kuaishou.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
CC: Yiming Zhu <zhuyiming@kuaishou.com>, <ceph-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 2/2] libceph: don't finish hunting on auth failure in handle_auth_reply()
Date: Fri, 4 Dec 2026 16:23:43 +0800
Message-ID: <20261204082344.3384434-3-zhuyiming@kuaishou.com>
In-Reply-To: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
References: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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
Content-Type: text/plain
X-ClientProxiedBy: bjm7-pm-mail04.kuaishou.com (172.28.1.4) To
 bjm7-pm-mail11.kuaishou.com (172.28.1.93)

In msgr1 handle_auth_reply(), when ceph_handle_auth_reply() returns a
negative error (ret < 0), finish_hunting(monc) is still called
unconditionally right after finish_auth(monc, ret, was_authed).

This clears monc->hunting, sets monc->had_a_connection = true, halves
the hunt multiplier (down to one), and schedules delayed_work() on the
ping interval as if a monitor session had been established. When
delayed_work() subsequently runs, it enters the !monc->hunting path and
calls ceph_con_keepalive() and __validate_auth() on an unauthenticated
connection.

Match the msgr2 mon_handle_auth_done() path in the same file by only
calling finish_hunting(monc) when authentication succeeded (!ret).

Cc: stable@vger.kernel.org
Fixes: 0f9af169a1db ("libceph: decouple hunting and subs management")
Signed-off-by: Yiming Zhu <zhuyiming@kuaishou.com>
---
 net/ceph/mon_client.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ceph/mon_client.c b/net/ceph/mon_client.c
index c56457378d00..7d0454c9278e 100644
--- a/net/ceph/mon_client.c
+++ b/net/ceph/mon_client.c
@@ -1327,7 +1327,8 @@ static void handle_auth_reply(struct ceph_mon_client *monc,
 		__send_prepared_auth_request(monc, ret);
 	} else {
 		finish_auth(monc, ret, was_authed);
-		finish_hunting(monc);
+		if (!ret)
+			finish_hunting(monc);
 	}
 	mutex_unlock(&monc->mutex);
 }
-- 
2.56.1

