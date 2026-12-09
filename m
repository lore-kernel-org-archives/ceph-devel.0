Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816710;
	b=aRFiW/8nRC3YAvvRjaWne53++0zBrZAei8NKGofdJ6Vr91wm5JEfFaY968V/37prAq+Y
	 zClv2y/dDaItTB5bwr68RyugGjcmYM0fo4SYIYK7i8y9K42MI4/w6ynvhDqXSvK6G8eZW
	 OszT8kOV51RZTqcqqExQN8LqVNDCdKLxB4AXk/giqD2pG5gqZyiCuWMWoXzLxqkDli5w2
	 BV6TP8jUoX8Jmlic4/DRy6QU0x9QgPGxjR0O0W9ROtXr7SSHrs84IwfqUHl5vjfjrcX8d
	 gvR2iocW2JDvpdlZHms2uZMPNDxzNHJlnfkwru98SSUau6163PSS80G+tHlH5fKuYZg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816710;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mO9mtv567TgE7HxKJTHJ3WDW5uiVEnLU5uEjNfOreGw=;
	b=gBAyHCBEoFt1MhvaztTMn9yQzG8e14lnVoZ15AHMedS51Lqk25t/Uqx0Xe2ikY88/MYe
	 8hx/SbM3YQJRczJHfLOULPbj26XPORD2U1mgO1WFFP34W+g8fqkas7gWLt4LbGnNTl7MK
	 hB1nKqMOP4aZofhrxBtBuGjDwdIKwO0D2mRYTYWFRBGVmQbWyICPCQzRu2h+8yeZkljqM
	 ruJG0ESSVznrkR1M1kNd7CNiSiQTAm0K2CZtyR7FG/ZFrlUWbQHwVsJchEvhufvflHRSt
	 zdrNUnvhMYwyd+ERsO3JY5YWMPC608w7knyxQLE5pBLK3hKgytk1fNXtT3SNAXoEcRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zg/w1pnL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA3C606A682;
	Wed,  9 Dec 2026 11:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zg/w1pnL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816709;
	b=ZXO62VlLayzCb8+dkg/C5HPSN2NcIpyoZ/SZIhFvBzD2yhvyLwSF9VsdSwMseUyYT4sb
	 AoxzEXaebFBATmD1uAa1nvJOoZqO/3xSwmxMtHdnlnsjYBrnF/7bMTx5RWCMiMdbL3IjP
	 mWVhp3gjQZ6mmNrJzracRO7vRX8UPHV0p53uxj/SK7p48pr4gxr/D8bxXOkJLJ2WJ7QQA
	 ZscWgycZfRavC7bNekHTtMqrXSGmRc5xhG2Yrk79xOTdBXb0MjiWTuuO4/Bv7bm5I3a7d
	 er2MhEok/iYudUBptUhpn55wgv7cV9eGyt03tnc6Du2Nh3wFcq9ptfzVt6IXwiPIr3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816709;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mO9mtv567TgE7HxKJTHJ3WDW5uiVEnLU5uEjNfOreGw=;
	b=E/5K8r8E7pgJA17iWRJoaa10rD1I07EezEQ6ibGWwgGBHRh0YS7dfjWqc98dLLQNCPmG
	 Wlb1s0aebmUxA4OGR1t2OANtRvHNzUWvI3SWGQ7Zecz3380Ibt/Y0DZqYO4kDxu4q6ffN
	 d1ZxX6eI/dZLBJT41TpfTF66yUEm9KM04av8Mg2MRzidplA8mnin26btfqa39CF8MmbBb
	 458sGH+lZdPhofZU883afmJMxJh5idJE5OdpFeiETy5t8Pv2OD3VCiiTix+6cfS0R1KqG
	 2OIeknls89531I0JhjFJzuA52wez/yaG/7Mm+wY1QAUPc5nkpyekhgeu1wTfhilXN9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF2F41F00A06;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816709;
	bh=mO9mtv567TgE7HxKJTHJ3WDW5uiVEnLU5uEjNfOreGw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zg/w1pnL3n+lRm+vuvq78VwqBSBqr1Yisul1n8R/BThCw7a4Mmy8M6iBJ/UvUr0aZ
	 T/fd5wbH6Kwf3dKwFwDyum0iBtTIez1PSwVIp9B358KAjhOS2T5WCyIAbOomTDPRhs
	 TakGPbXR0M4CeGHls/RhfgrL7F+K56+4jzQzuuXR2rxYfic0zJDuIaDiyG/sP6vY4+
	 60ByRy9855oqiM4wq5PKnEDFQsgdhEh3j4BuVjDNM23ZGJvY0QjAhSch39TjVU/uDZ
	 YmdiozLH7FEYx3G+wSPSX03G2xrrmRFPRtYeeOn8zmgG0hsirDdBht13c1ob3b6Cks
	 bhyuyiXhiDvSg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B56D518BD;
	Wed,  9 Dec 2026 11:45:08 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 09:32:42 +0000
Subject: [PATCH v2 3/8] libceph: don't carry a sparse read's chunk into the
 next message on msgr1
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
Message-Id: <20261209-b4-libceph-revoke-fixes-v2-3-6708829b13db@uk.ibm.com>
References: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
In-Reply-To: <20261209-b4-libceph-revoke-fixes-v2-0-6708829b13db@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Yiming Zhu <zhuyiming@kuaishou.com>, 
 stable@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816706; l=2051;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=JV85oicnfTyCD2QGZYR5a5bJ52Jwnlkn0w/Pknwj15U=;
 b=sQo3vP846myISru8dpF5IHU08RmrdoeP7pdTGtjR6QFMfDlFvMkD8pAXhAK+ZJmCvY2fYAh6y
 hHhib//JwQmDtExHtywLQvNyl080cZ35k7+74oafmtvTAeGMGzAX0ly
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

While msgr1 reads a sparse read's extent count, extents or data length,
con->v1.in_sr_kvec points into the OSD session's sparse-read state, and
the next pass of read_partial_sparse_msg_data() goes on reading into it
before it asks for the next piece.  Nothing clears it when the message
is revoked or the connection faults in the middle of such a piece: the
next sparse reply on the connection is read into it first, after the
state has been reset and the extent array it may point into freed (by
finish_request() or osd_fault(), or by get_reply() once "libceph: reset
the sparse read state when a reply starts" moves the reset there).

When the piece left half-read is the extent array, the rest of it is
copied from the socket straight into the freed array: up to several KiB
of the next reply's data written into freed memory, which KASAN reports
in _copy_to_iter().  Otherwise the next reply is misread, with an
invalid extent map or data length, or an extent count so large that
allocating it fails.

Clear it whenever a message starts.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: d396f89db39a ("libceph: add sparse read support to msgr1")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/messenger_v1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ceph/messenger_v1.c b/net/ceph/messenger_v1.c
index ca898b88e23e..056fa3cd63f1 100644
--- a/net/ceph/messenger_v1.c
+++ b/net/ceph/messenger_v1.c
@@ -628,6 +628,9 @@ static int prepare_read_message(struct ceph_connection *con)
 	lockdep_assert_held(&con->mutex);
 	BUG_ON(con->in_msg != NULL);
 	con->v1.in_base_pos = 0;
+	/* a revoked message or a fault may have left a sparse read's chunk */
+	memset(&con->v1.in_sr_kvec, 0, sizeof(con->v1.in_sr_kvec));
+	con->v1.in_sr_len = 0;
 	con->in_front_crc = con->in_middle_crc = con->in_data_crc = 0;
 	return 0;
 }

-- 
Git-155)


