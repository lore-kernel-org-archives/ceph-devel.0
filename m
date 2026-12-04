Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.208.135.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372731;
	b=sARxqtjfom5SjN/LoWA++g03d8WgjUldRugoe38Xq1Oqt+Pyt0CuTxV5M6SdVB879gHV
	 H4XOHRZy+sT6tuYp6jUhufwesGXOURqj16fkoj8u5Ldgodgjf21llePTRCBysBjqR8/ld
	 YOW3GONhDYrYqPnnqgB4YyXUH/gz6JEayc43sUryDLSyhLaxER0Nfq0TOpnUD/KwtYvdx
	 HgtvDvSf8+VJtMUngjKPnNq4fU3w3gFP7OvuqPo0VMgQPtI645fjlZW512xSBtW7fV9+E
	 6pm42CX4uK6rR4Z/j2AR3AJhOCrUnqnlDAenBjwPp+LPFmYeACd0eGoBub09s1KMpwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372731;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:From:To:CC:
	 Subject:Date:Message-ID:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy;
	bh=zXge1jabi8SNhqXAdA6HREuxLSRonhce/I5Z+CaNIsg=;
	b=o66ay843m5jyxcqNAO86ESeV7v3Xe19XVhCJxZI7gMxBgwizQhuyE9nFQyzrWvok38VD
	 PK7PmG6QgDK/cTbHAo3Nsgw7+YhY2dA+8MtisDeWfNSrR4HvhS0gekHWdQIIZ7BHXocPy
	 /rtvpxNsGoGten42ogWqv+v6yxCHwW01nZQuymkKw3SJ1JHCyG1hY/gTN6qrlCrWQPHW6
	 ywYdD5/eSFQty03Apkc5y8T6CY6OQEaXLvkeT9wAR7VIoyU/6HCUp3SKJsJR31LHMF2NZ
	 vL81d6lnP/3H6HUWCyD5/zZyY1dLPyQj+IWCH9LXpzpeu6fYfWjuvTMaAigJrB8zxlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kuaishou.com;
	spf=pass smtp.mailfrom=kuaishou.com;
	dkim=pass header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=pC5He8+9;
	arc=none smtp.remote-ip=203.208.135.72
Received: from bjy-spam.kuaishou.com (bjy-spam.kuaishou.com [203.208.135.72])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87606606A322;
	Fri,  4 Dec 2026 08:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87606606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kuaishou.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kuaishou.com header.i=@kuaishou.com header.a=rsa-sha256 header.s=dkim header.b=pC5He8+9
Received: from xm-spam01.kuaishou.com (unknown [172.28.128.161])
	by bjy-spam.kuaishou.com (Postfix) with ESMTP id 4C00067F37;
	Fri, 04 Dec 2026 16:25:29 +0800 (CST)
Received: from bjm7-pm-mail11.kuaishou.com (unknown [172.28.1.93])
	by xm-spam01.kuaishou.com (Postfix) with ESMTPS id 4jgl1D1Kbdz9vBMG;
	Fri,  4 Dec 2026 16:25:20 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; d=kuaishou.com; s=dkim; c=relaxed/relaxed;
	t=1796372720; h=from:subject:to:date:message-id;
	bh=zXge1jabi8SNhqXAdA6HREuxLSRonhce/I5Z+CaNIsg=;
	b=pC5He8+91T+0aamEDWOijtkTCFXCFlWYqQj6VK5EZTVlINbnzM1S+18iqLNubJCzH/BVgd0MHvd
	Ll+1iuMO9UrDJ7auzlO8dLtPGhWS7SMMSuBp/Bx7UXlM0ocYZvuYcX8a5oZ7Vx8D5OZeCQg0h31+Z
	lmu7JpvZ0vd9u+B1kWU=
Received: from devbox (172.28.1.32) by bjm7-pm-mail11.kuaishou.com
 (172.28.1.93) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1118.20; Fri, 4 Dec
 2026 16:25:19 +0800
From: Yiming Zhu <zhuyiming@kuaishou.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
CC: Yiming Zhu <zhuyiming@kuaishou.com>, <ceph-devel@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: [PATCH 0/2] libceph: fix NULL ac->ops dereference and hunting state on auth failure
Date: Fri, 4 Dec 2026 16:23:41 +0800
Message-ID: <20261204082344.3384434-1-zhuyiming@kuaishou.com>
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

This series fixes a NULL pointer dereference in ceph_build_auth() and a
related hunting state bug in the msgr1 monitor auth reply path when
authentication fails before a protocol handler is initialized.

When auth protocol initialization fails (for example, the monitor
requires cephx while no secret is configured), ac->ops remains NULL.
In the msgr1 path, handle_auth_reply() still calls finish_hunting(monc)
unconditionally on error, clearing monc->hunting and scheduling
delayed_work() on the ping interval. When delayed_work() runs and
invokes __validate_auth() -> ceph_build_auth(),
ac->ops->should_authenticate(ac) dereferences a NULL pointer.

Patch 1 guards ac->ops against NULL in ceph_build_auth().
Patch 2 fixes msgr1 handle_auth_reply() so finish_hunting(monc) is only
called on authentication success (!ret), matching msgr2
mon_handle_auth_done().

Yiming Zhu (2):
  libceph: check ac->ops in ceph_build_auth()
  libceph: don't finish hunting on auth failure in handle_auth_reply()

 net/ceph/auth.c       | 2 +-
 net/ceph/mon_client.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)


base-commit: 7be4bc52fd9e0e55dc9a2e0232b89427d2c4b614
-- 
2.56.0

