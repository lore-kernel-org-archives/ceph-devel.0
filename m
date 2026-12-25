Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798199744;
	b=oXdFG1/Cai/DywgKK1Vkkg5T89KiVcXBWzsulnD6hr4mlLjnuBxUllHvQ/YeQ3loE9db
	 vAK6RwFQJQoqFbMbt1bbmZsBB1y8prev4YhSvEZSnCgSSUaXVqwSrTrz0PCvkDOzLCvZg
	 ebpnxiRqAn59AC593439CiDBPoMd8FAWPg2UiQuUhUmdUSXPbmxVzoNbVDobVutpeZ6sV
	 VmRiuDX1i4teBvTd3bjAda3iKyXDgtomd+cEbKQgl5cphLC7crJUdmHBlUnsIXO85xo3M
	 Xuj1oCDVAToT880IqPoU3C9h/ODbVSxoiKYj7cX9HfUBXm+Xa5kl0Enm7e96oO+mt8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798199744;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s27fHInMcZSDh50MhchvLDKHidw6A35HwFUeq4Acmg0=;
	b=PTgEYzSW6A4mu2pvpfw2t4BLV61ktsBKP+YdmhdzRR/EEYKsUbWP80YUkd5uukqmFsDt
	 vntUZlEpQlztwQkePs4Ykog+1v6i29PIlHWjbKLyOY8oLzlTIzXrFKB11+F6mYIdK9nPg
	 MBe3lN9sF+koq/z80yxBLvJrt/x3ModsfiqCIZ18NCHTmh/aST02HtZ0Xn8WIsX53qJ+a
	 7xGz4U00p1ifBMwFg2QHcDdnCFFGIDtWTlnTzCP3/QRd1HSIuC7zQZB1ze8b6ZYoiMI6L
	 wM4pndkFYfiQc6TXisYQbuoQXmBE1w3ItyjM4mqlABUGQdug4mIelu5egOyE7ni0dcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMEuclZq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F99606A6A7;
	Fri, 25 Dec 2026 11:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DMEuclZq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798199744;
	b=E2oBnYu4qfLMGLeSaSNL46AAqnuy/hF2zEAbziUAasqPxfZ52KYo7FAca329aciJMocH
	 bLTH6tS6qLnOzusAib5QiIYXvoQpTjxvelPBNyrBI/UbGFeimwlzVw+eb63utm82QW+BD
	 frWFF6rtp9MHxy13qXgVHkEV6x/BkQuKu+tNAnbIeHdGypra1o3F9J/Sr2dRHCz93F4H0
	 NKmZGGUTrxgYRZyvYVWnTsHp6P+caYKURm2jum/X28ZsFGN6HtT1/qLCC+pRtVsXDKSrS
	 QNrTI9SzZuCdfc8D1caB9OBJDST1U7rw83ldAGk7J6WZfPRLjmDkAPbxiMY3ep6mTuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798199744;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=s27fHInMcZSDh50MhchvLDKHidw6A35HwFUeq4Acmg0=;
	b=ifmCCl14V62coDlzTSb0dwQF8cCEMIfly2jPH9/Rt0SsqcHCfqzUP6waePRSioo1NB0o
	 trmGCvgeR6WQ40fHOyZYBDD+aJCWxkShWgTjEbntSnPREQMWtgdLIZ9I4L8PbDQI8/3vZ
	 uGo2JPrYLVg2TEK/1z8r6oYlEAnN/JwlvM48OQTXTeJKvf52pLM1BvjdvrOFWoaft97gg
	 GOsB04RxWuR3e9AMOS+AOn66qJPF00EQ3O1MVI1OnKRqyOj5aItQimizF/vG32ouC2XTK
	 CUef7GihhflLcQyF9TeF1b/N9E1s+/H2MknPX+tOeuFKZhQZ1+hUgw9jHVXPOvz2+2Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB0F91F000DE;
	Fri, 25 Dec 2026 11:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798199744;
	bh=s27fHInMcZSDh50MhchvLDKHidw6A35HwFUeq4Acmg0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DMEuclZqVA0oCXwYkWz8NCFUPAgzPUBsEZ1gmJeuHF9nJFCAHvKswEbAGF79F4h+h
	 SBG3FTYwz3jDujRr4bKq+7TXIhIQKhWgBvnnDGPnD2NHxlEeg/gPrAQLGHIfwKOyLy
	 zvR68nT8C2I8GCQeRN7Jyrs21jZtFlXh4ELAmRcUy5Z3GOPU10czAZ4Cib6kKgmKNN
	 hk73OIrCutGMtZQvv5aqK7YIf130Tv0SJgAKmHt3iPS5oEt2mAmVkJDoP2l1Q++1I9
	 GATPnjisdbtQBfHK9MyEAZhYHznk9R8DMbG2g2kw3Vs2XJggjFsE6M73JTsC9jwI1W
	 wmupd30dp1BUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 41F9957951;
	Fri, 25 Dec 2026 11:55:42 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 25 Dec 2026 12:55:31 +0100
Subject: [PATCH 05/11] fscache: mark an object dirty that is opened for
 writing during lookup
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-cachefiles-state-v1-5-583240f65562@clyso.com>
References: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
In-Reply-To: <20261225-cachefiles-state-v1-0-583240f65562@clyso.com>
To: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
Cc: netfs@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
 ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798199734; l=1587;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=9CBH/45bed8fFKJyW1gsYX4jRmFIJfk4wD/L9ekKQFs=;
 b=yAfk2PmtxgxXjuUncjq1ZKy2jAo3jmrpQMOYsvxQNj9aCYsOQXuA4itlE/kkhrrl8o9XPs5cc
 Csh1hQdCuakAtA1mC1KNquE4phDZe/jsexM12zDG0i2DDRw3EesqV/1
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

When a cookie is used for writing, the object is marked dirty on disk, so
that it isn't trusted after a crash.  If the cookie is still being looked
up because of an earlier user that only reads, FSCACHE_COOKIE_LOCAL_WRITE
is set, but nothing asks for the object to be prepared for writing.  It
stays marked clean on disk while it is modified.

Set FSCACHE_COOKIE_DO_PREP_TO_WRITE as well.  The state machine looks at
it when the lookup is done.

Opening 40 cached files on ceph read-only and read-write right after that
marked 10 of them dirty before, and all 40 with this patch.

Fixes: 12bb21a29c19 ("fscache: Implement cookie user counting and resource pinning")
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/netfs/fscache_cookie.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/fscache_cookie.c b/fs/netfs/fscache_cookie.c
index 5a226f9cbdea..062ef091721f 100644
--- a/fs/netfs/fscache_cookie.c
+++ b/fs/netfs/fscache_cookie.c
@@ -595,8 +595,10 @@ void __fscache_use_cookie(struct fscache_cookie *cookie, bool will_modify)
 
 	case FSCACHE_COOKIE_STATE_LOOKING_UP:
 	case FSCACHE_COOKIE_STATE_CREATING:
-		if (will_modify)
-			set_bit(FSCACHE_COOKIE_LOCAL_WRITE, &cookie->flags);
+		/* The lookup prepares the object for writing when it's done. */
+		if (will_modify &&
+		    !test_and_set_bit(FSCACHE_COOKIE_LOCAL_WRITE, &cookie->flags))
+			set_bit(FSCACHE_COOKIE_DO_PREP_TO_WRITE, &cookie->flags);
 		break;
 	case FSCACHE_COOKIE_STATE_ACTIVE:
 	case FSCACHE_COOKIE_STATE_INVALIDATING:

-- 
2.53.0


