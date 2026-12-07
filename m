Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684584;
	b=kXIftKYkOgN5XBLgdxA8viTjavtXMPcw9vw2vSTrFWFML+36A8bZ0TFGqJOV173In7o4
	 uWm3zNHXvwyKTKf02Wl20Kk4lpUm55+JKjNuAZjg8XHbX7Wr+tlahFdZn8W+4T9DQTgPc
	 R/Fx5oY7Bs4u+eFsqnUfJugfSnGbvyV2/h6y5KCR9BGHL0y6LiQs8QppbsZPfDZu25hIR
	 +XaxiTxk7VOKc7NPYfRpp3pAgDQqtvSE9eQbysGFRX8Ma+nKY7TxoP8yDgY0hNs8KyGjQ
	 wSLYfukF7qr1I8L7DNmWVIKY3zbIcTXP1NRmLy+7uoZVFcn3lXNdLfSBityjnnfOBTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684584;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WBfva0R08M5N/so3gScpNvs3BgpeHyDtxZmCe2b6z18=;
	b=DpnO19sF26KfTfe6etaqJoBf0VOswpfP9sSz0a3zE4w6bT88dUAXXbV72ZX09QL1iZTP
	 sMcOT7l+rXs5lYJVnPuKk5VWBizO0GVKmoAS7vARRafe3YDXS84H2y43qNdrUY8nwxKSk
	 8CA567lbHAhpKYbeiEH7ODin2ow0vhb8c+YwmWVp9aqoIeMl+XJVDuKwuEercUnQvYwWz
	 8ClaMrhjaFOdeXKLm/I5akAJvgXdEAUyqC0ywyVhkaojexonb8RVRts++DM8BOC6cJW71
	 vcPM/xjSC/OoEpTlDWl9Vovg3j1gbq6qTOoNQiAoEKPjqYMEdeHs8erKBKghS/K88Rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtUFIatu;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54DC5606A32D;
	Mon,  7 Dec 2026 23:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EtUFIatu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796684584;
	b=KcmYcer1KuX9do6U7YcTNTztyW3Fp/bjnid/3sdiYEdhL+dmvOw6lz2TcdesRmAw/g2p
	 Lt4pMcHsaAeYT+iUPWLPvTcVx/islP0KfZMzha0ieHNvNqHuEHSRvG/k4Cy1WQO74g3S2
	 A7rqHqZ7z3uAWcS8y6Ex6lF2bA4+fGNv0Gj5a2SKakMQwEDOf5XYN7WSIVrcMval5HRFK
	 GEyaJ9+vsiC/LwZZQfGdlVv5DDUoypLwTLxbMEDA7tvBNYggYHuH5Ni+7J69GacvvIUZ2
	 FppslsgCQba64UPCzynCujxlgle/VC+K/gkXYc9Kly+i/19ZVsPwXnGHlXdqXY7+c+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796684584;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WBfva0R08M5N/so3gScpNvs3BgpeHyDtxZmCe2b6z18=;
	b=Spt91H/ZYO47omx3hjPZ4kJ90llORLwyhDjdyzwcZiicfG6S+PZmMVc8sO2AdwkSpyhN
	 Jb1E4iOG1yiA1otk0vIFTxoWlnroP8poBgoG4i6E+5aUbZRsJ8RdRnTl5h3miGWW/yfLz
	 YtRt4dPbFGr7QOiao4Z7PrZNodQxdQt9N6u6kgNIDX2rlpMe7AfAn5YFlAzrg6dV6+45W
	 9B5QTGaTQhPYGPaI9LQDvZj9g7O80GZsQMwzbPGbWfVctr1+jb/OTcwCwMSkxwRFUfNS6
	 mDVUG/w5iyCL6I5lLAR83iw/woRxVGlS4ke+Y0X6YdlseXVheLLNX5BqBFnewckp6zQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8681D1F00936;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796684584;
	bh=WBfva0R08M5N/so3gScpNvs3BgpeHyDtxZmCe2b6z18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=EtUFIatuE8I0gcGuWMzRpwElCuSsfEGlVTtS+c5iWqbyUyCGKwuyzW7JqtfrXCyXx
	 MVqseJIruadw3v9yvcA329CNeeJDj0OnVY2XeKlOukwQX+rdejvUAuv3DA4jV1VUJo
	 cZIyAoY0/YigCqYaRP9GypCXufwF4MMfov6Nt1oUJb4QZHtFmu7iCXo1OdE5fqW7+N
	 +NEfEvSFbCD0sS/MNo930ZHU8BCEgVq6NnfHYHKlnC4hkrOAeDj6fnQ8oMqcN65Y91
	 SpAgSNl36WTptGn+Wu9l+WCKirs1QjermKl2F6guIJbHT/zvOTeuSR6Dh6CH9CDhhc
	 Re+lkLjC9dm1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1689250F7A;
	Mon,  7 Dec 2026 23:03:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Mon, 07 Dec 2026 22:59:51 +0000
Subject: [PATCH 1/8] libceph: free the encrypted tail of a message revoked
 on msgr2 secure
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
Message-Id: <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Milind Changire <mchangir@redhat.com>, 
 Chris J Arges <carges@cloudflare.com>, 
 Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796684581; l=1320;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=fwN134z91ap2ltY56pfH5+DqTZjZfmxuVMSw9ERDnas=;
 b=6PvSUj9HkvY+kuSR8GrOZggncbUO9vO4w/wpMpNLwQWX1xkAR3bcSP1HpjTPKR3lh9/Vq/6IG
 LbfdxQDNaSkAf7mBug6OJiwISXF4iMLG6+5uZ0ObczzdvYRpratswGJ
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

In secure mode the tail of a message is read into a page vector of its
own and decrypted from there; decrypt_tail() frees the vector.  A
message revoked while its tail is read has the rest skipped instead, and
the vector stays: the next message with a tail warns that one is still
set and leaks it.

Free it when a message is revoked.

Found and fixed with the help of Claude Code, an AI coding assistant.

Fixes: 2ea88716369a ("libceph: make recv path in secure mode work the same as send path")
Cc: stable@vger.kernel.org
Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 net/ceph/messenger_v2.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
index 9a725541f89b..bbfd89dfee34 100644
--- a/net/ceph/messenger_v2.c
+++ b/net/ceph/messenger_v2.c
@@ -3965,6 +3965,14 @@ void ceph_con_v2_revoke_incoming(struct ceph_connection *con)
 		WARN(1, "bad in_state %d", con->v2.in_state);
 		break;
 	}
+
+	/* the rest of an encrypted tail is skipped, not decrypted */
+	if (con->v2.in_enc_pages) {
+		ceph_release_page_vector(con->v2.in_enc_pages,
+					 con->v2.in_enc_page_cnt);
+		con->v2.in_enc_pages = NULL;
+		con->v2.in_enc_page_cnt = 0;
+	}
 }
 
 bool ceph_con_v2_opened(struct ceph_connection *con)

-- 
Git-155)


