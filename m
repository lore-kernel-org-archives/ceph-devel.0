Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590593;
	b=tjlTts+T0Oki5vn2w5v9wVLJtAWPrTtimTyTNvS43/yNjfeSJuPxL929M3AN6swPoWjI
	 0ag+zei6rtajPUAJPcijwPMyYeRp2kmBjmkS6pnIxNyHh8Lx/RXRaKRizD9RyxkGUzFAl
	 bHF549qk1zRdJOU+N14XH8FAT9RIyOfYuxzfdnow7zsatjXnaAvlgLSn6EUxOSJDS0bvQ
	 QTxCftCKGTt7MLnPnCAllcBMfbePBV3TvRn52SrvE6ueA8vFM2YMjmo4Gx1wQHll8HoRP
	 O07Bzl4C4wsheuSHPJ5UXY01Qwl8McMqtqdO6XETcTJZEKYcBzPDw+4hu64NVAo4hVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pB3vIOrNuQ0vkGF8w9VVZvtEjfINbCkAnYvwisrdXSg=;
	b=0VRxqn5PR2T08i3b0RvXchZijse7zZPwsJGs00qLiUEEN2eztNctddJr8Q7ze2+ph02A
	 anflkQuKTiBkpmJY5OLgWcl/UqIb5FmWD+d7IbKjE03x8bEf0yND6DhmtyLdPI+3eS+0A
	 Abx5v8zddx8hEd5J1quJLA6yQWKIEg47zYCUgwveQ2jgbg+pYaW1XoF3wRgbxP3p4A3SV
	 Ul6terBBwJZpZUmSGJrCZ3BR04qZJLawDEj8v6hcs5fuL1H+Ki8CSWlmliNOqv0rVd0d4
	 3ifVttaP3gq6sOV1XbsDxwZr9RfBmhS/H34UrWJCsv1tRTobXUbzja4AiWYvzae4Neg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPfocogb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C29ED606A31F
	for <ceph-devel@vger.kernel.org>; Sun,  6 Dec 2026 20:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C29ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPfocogb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5960999eec.0
        for <ceph-devel@vger.kernel.org>; Sun, 06 Dec 2026 12:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590592; x=1797195392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pB3vIOrNuQ0vkGF8w9VVZvtEjfINbCkAnYvwisrdXSg=;
        b=iPfocogbBsieRwmffRt5NJeiHGbqPIKoSfbLT73EheT+wg5ODJryBF1LheB9YEfqKd
         ATYGprXj7M+cbWYSXiZhzoNY5CPPIZ/zURFYVFgRZVNI+4dtE8EYFFpzrH9XxOh7sbtE
         8TnOzzeZgvL9OfnMWEe7r+NsnZHQVd/uvAfvL7x6Eo/gNLhwvaIQx/KMlDEDWtbMEEIi
         XrYehpMIKMWFnO3sdYlelOvS5fEx+qYvEZw9bbHfrUqq6lB4LY7LF21nGYS7wRWN640J
         5drxg1eVc/fN3F81zoNaJrf4/m/Rto1Tc4w3Cwe9snhy0SyFVT0MDj5AE18XeKpCPhQy
         h2gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590592; x=1797195392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pB3vIOrNuQ0vkGF8w9VVZvtEjfINbCkAnYvwisrdXSg=;
        b=1WAd6mHU3sKg+TdTy8PBArNsdAU/aoNspoWlGmZbBBZicq8VBklrj+0yvs2F40a2jH
         WY6ZFptvNxbQXrUPtsy4PV7ZT+avTW9RMCIaZgi1ZVP2n5x+Lal2nCQSQbEsenR2D8ZL
         CyoEWCYM11QyhzUk5rNnsf0dNF/TlzGN9toQguEMcHDOMjmLrDUbwt0u9qV9xxuRHtJ9
         RVF2hXRlSbfmWdNyv5mfjisIQSqyIM7IkT00gOV98/33AVDAf2Axt+Yf3wWFrEfEdjT1
         iYDVGurQCZXKAMmFsLfIJNiVa9qjYVHmxdwrEMNxZn4vXHIDn2j8x+XRZO3UkqqUeLgY
         GfIQ==
X-Forwarded-Encrypted: i=1; AL+hErHOvfcQmc5LaqGwjcbCYM6ADZKW6oa/VUKYjhM9/aEFOAzGbbYxnr6G/8Z9tblT+3iK/eRUvUKotZDt@vger.kernel.org
X-Gm-Message-State: AB4q+uGzrDtN0J9lLvvv7dH1BJXQ9HMwaXMdQIXcd+LdsOy/opTcKb/2
	GLFkJ3H6A19SO4zrX9sx+vd0AD7VlGKNl2qRTuiYwHZWOT3UDY23Hl08
X-Gm-Gg: AZFdTZd0hqHmV50Upl9dfxKQ/pviRr0dM83csckCG6xpgI1+fkWyaZ9nYrJVQx1cnw2
	uhLUkdhmVzbq/+FsJNB53N6ZPQ/DH/VYGg2l0TVtHTe7ehqjWZMAFLLbSErWg0hMQH0C6UoSnex
	CBHUNC+PpQ+pI+nAuP9mV3LBAAzKtX3xNiCFsgIg+NcZX9btxcAqebMi9gKFua7D1aK4Zk5hx2L
	lwY4p0pQIqHq5yzOb5223K3fF4ZWlkPJNtJRCN8DLGGSuYNyHJw+ztGGe5o4asnZW8ZZ5Up/PlM
	AXubFSnFU+0iRVo+o8denQGigv3suM71NQ9g/wxws/e/QmGG037FAO/333hYyk5yhq+DjOqZ/9Q
	vvUbNGpYcDVZ5kS4XQe0I8m8fR0YyCOfOdB9nQz7fThYDFlt+9hZUyBLZVkUZ69eX4v9G5cyoW7
	v8iXGU7C8eKwo8WillBReJwdZBrbGedc7RAoVvhHQNzv7Ekil9AjP6VRu5JgO3YCDgBHU3ggXSV
	0mdU60H3zvtYjPteEg+KjjYTTuCsv1utt/K5IqqBV2Vay1iY6C42CFeZ414MykLTG3EBCl5mD3g
	HljAD7YtCE1apsCsLS4Kg3DSGHjTO+3RqW0d6SIo7xnx1E5x+jGixFg=
X-Received: by 2002:a05:693c:8949:20b0:387:5b70:dd41 with SMTP id 5a478bee46e88-3875b70e1c7mr6980694eec.35.1796590591792;
        Sun, 06 Dec 2026 12:56:31 -0800 (PST)
Received: from w2lab-server.tailc55e91.ts.net ([137.132.22.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm37920422eec.19.2026.12.06.12.56.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:56:31 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Yiming Zhu <zhuyiming@kuaishou.com>,
	ceph-devel@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] libceph: check ac->ops before dereferencing in __ceph_auth_get_authorizer()
Date: Mon,  7 Dec 2026 04:56:26 +0800
Message-ID: <20261206205626.1574955-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

If monitor authentication fails or tears down ac->ops during negotiation,
ac->ops can become NULL while an OSD or MDS connection still attempts to
retrieve an authorizer via __ceph_auth_get_authorizer().  Unlike sibling
helpers such as ceph_auth_is_authenticated(),
ceph_auth_add_authorizer_challenge(), ceph_auth_verify_authorizer_reply(),
and ceph_auth_invalidate_authorizer(), __ceph_auth_get_authorizer()
dereferences ac->ops->create_authorizer or ac->ops->update_authorizer
without checking ac->ops first.

Observed during protocol fuzzing on an instrumented v6.19 kernel
(KASAN; Tainted: G B from an earlier KASAN event in the fuzzing run; no
standalone single-shot reproducer exists):

    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN NOPTI
    KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
    RIP: 0010:__ceph_auth_get_authorizer+0x1db/0x3f0
    Call Trace:
     mds_get_authorizer+0xf3/0x160
     prepare_write_connect+0x422/0x880
     ceph_con_v1_try_read+0x4ab2/0x6020
     ceph_con_workfn+0xa26/0x1340

Return -EINVAL under ac->mutex when ac->ops is NULL instead of
dereferencing a NULL pointer.  Compile-tested against
v7.4-rc5-gd14d00a5fea1.

An AI assistant was used to help draft this patch and changelog.

Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
Fixes: ce287162d973 ("libceph, ceph: make use of __ceph_auth_get_authorizer() in msgr1")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 net/ceph/auth.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/ceph/auth.c b/net/ceph/auth.c
index 17660bde896b..c4fd5d71ef11 100644
--- a/net/ceph/auth.c
+++ b/net/ceph/auth.c
@@ -315,6 +315,10 @@ int __ceph_auth_get_authorizer(struct ceph_auth_client *ac,
 	int ret;
 
 	mutex_lock(&ac->mutex);
+	if (!ac->ops) {
+		ret = -EINVAL;
+		goto out;
+	}
 	if (force_new && auth->authorizer) {
 		ceph_auth_destroy_authorizer(auth->authorizer);
 		auth->authorizer = NULL;

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.49.0

