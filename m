Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796823669;
	b=gqIuEyVBTOA1hRSvL1AaAZ46tO7JtWkgXnYN+C9QpekwC8YyfKEm0cjLRcrYf4oR4whX
	 inI6ltCIkacpRicWt7shzjlpBgHP+pQnaIqVMIpNvQ1A2RBXmOSHYfPcAqvmJEIjFEMuW
	 qNx9eVgdSEFmMma//zipbHwgDNJIyZh7hOilh+VN+FByLwEVMQyd7vqfLfREr+brVTQFl
	 dHd/PMkAwP3Mgcs/0djxgejbainzOmm0Iajs7OzlJgjRzSz2OvnrdBnP41C+4EY+z1OaX
	 5ounfjEcOLl7k7XF8veTtN7v1YJR7UX6clFWRbV3gSS5KTlBQepSWBnMNUcsPwvk08g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823669;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CGL/if5WeIA5Hig4ZijzOJhunHD6mr0OOE5Vo5/fyUw=;
	b=KfWEexbst/+jlH05ZP4Cvhr4RLcBu3U9BLgVthn35xuilBOIYyq/snsesAODl+VzQi2z
	 uA+W89mx4YBsADOkpTJW1Gz1o9ArPJ9oy9xl94Cf6ugNotzOew3hIlvhZNJXQVPXWDzCz
	 vd51G6QZwieblZnmjTJbadvMS8SnfHBKW4Z/fGCGlplaVkcs43gkq5F1p3K8qucxEK6pH
	 RXzNsWxxx++QvYNIKvz2Xm9hvp5fnT/JjkxdtttpIduHBF228OO6xP3JWSSM8l9a9Upcy
	 N+9BZUqOgqfz2BEmJ1PRZn4saY031qTqhia0TQN+xt7DRk6MXPPbciOXsyfRqQQaDcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEnEzWF0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A72460A6F7D;
	Wed,  9 Dec 2026 13:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEnEzWF0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796823669;
	b=KoPzq3An8ynr+h2/MkxFM2t7XisCyrrr8tqVnBLODkFUAirvotAWADng8onvBW89pCB2
	 OzhZlUfyL0cPejnwE4hQRVNQkTjn8yRU/99qvk/4CUGq3wgYGkYYdhHXe3NcP6h5GSTxl
	 I9ieeXAqzkht46Hg8k3zbEAT5I6Wg1Ne+RbSUf/gUb0dvI5vTSuPjeHkE16q9k/bJcy/G
	 BbjHyWOhNPVr3b8uFyv85ZDGJ2fHNEu6UsxjKbHtUrhCBvG8Pyo1dfPY5Rl5041E2a3en
	 4egg1ndXuxYu9dHwJUPrtoLsDK6lLhEpBRERU0wxcWGA+ndpcofZCYcQlHSSK03+XqA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796823669;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CGL/if5WeIA5Hig4ZijzOJhunHD6mr0OOE5Vo5/fyUw=;
	b=Z8xS6gY/OJgCMla5HeoCAyOqq2/zwmA3iOnVkHzlqVmXreW2r+krPEvPoeonxh1zIcuC
	 qMSOl/B8b7cSxqjiBoAtqwxQQmcBl3v7RObYV4KOx3tAM2VvhcquHCZBfOPVQDqDP0jtT
	 /yHp004UGGB5Btm//D5MDVaL4o1NHt9+TtWlBnmz80ZVnnkwgsIquSLiZeyUNvAZhUGAS
	 sM1GEKVUnq5Q0mOxAr2oUXgsfxQ7hPzSL+L0BRVirDD1SKGxr47LrG8JU1iNJ0gQrE5nn
	 s7IR63Qb7+HfUFLugIG4vGJ78jFrEsgWq6vouB8EQFnUqIBrI8UTuhsrfP7ktioH+hw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E36C51F0092B;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823669;
	bh=CGL/if5WeIA5Hig4ZijzOJhunHD6mr0OOE5Vo5/fyUw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OEnEzWF0/Knqjrgi8xIA/TGUqZi+ywoz2TcQmEagV4G/v6LDZ+YdCt3VN5wfA1Fck
	 t+lVyxvNSY4fH8wIwuBFnkBT0S+VpXFTeHphPh8Trm1omFwer6ArAQvrSOvcYAByZV
	 1AfkpswaiM/ovSEdbgAjvnueGsEN3FMRNqu0gSuTtjEoFQHWUBPA3sG5KZPVx6QO9o
	 k6TBWt8W9FbKJJfuz2HFFEODwHi4JpUBmy4M2qkRGpNhL22z+381J5rUAi7MybvNO8
	 mPyin5vXW2twJzQV8mZf67ouQvike9IUQaJBtIOoxczWo451B5IE+jVbwX5QOLXCDO
	 bxwUxaQK6/nUA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4D1D6519A0;
	Wed,  9 Dec 2026 13:41:03 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Wed, 09 Dec 2026 13:40:59 +0000
Subject: [PATCH 16/25] libceph: add GET_INTERNAL_VERSIONS_V2 op and EC
 direct read flags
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
Message-Id: <20261209-libceph-ec-direct-reads-pool-migration-v1-16-855629aab191@uk.ibm.com>
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
In-Reply-To: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796823656; l=1666;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=OrS91jBRa0fe/k1oJgXCXn2/Ct+er/AGyp+jVd03GIg=;
 b=R5OUfP4ujzrjcHaEwMqE3AeDjnNNU4yCwpCPTJnnn2zod2u+iKlVm0s4lZFaNY1i+2dEtRm5p
 M51vmHgf//qBMPRn6uxNYlnbk2k7Y9OaWSzPv1q8/tWt7tVop6GfMAh
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

Mirror ceph.git: GET_INTERNAL_VERSIONS_V2 returns the versions an
object's shard has, so that a read split across the shards of an
erasure coded pool can check that all of its parts are from the same
write.  CEPH_OSD_FLAG_EC_DIRECT_READ marks a read sent to a shard
directly, rather than to the primary; FAIL_ON_EAGAIN and FORCE_OSD are
set on the sub-reads of such a split read.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/ceph/rados.h | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/include/linux/ceph/rados.h b/include/linux/ceph/rados.h
index 5b5c33845301..31006b1ac54a 100644
--- a/include/linux/ceph/rados.h
+++ b/include/linux/ceph/rados.h
@@ -226,6 +226,9 @@ extern const char *ceph_osd_state_name(int s);
 									    \
 	f(LIST_SNAPS,	__CEPH_OSD_OP(RD, DATA, 10),	"list-snaps")	    \
 									    \
+	f(GET_INTERNAL_VERSIONS_V2, __CEPH_OSD_OP(RD, DATA, 34),	    \
+	  "get-internal-versions-v2")					    \
+									    \
 	/* sync */							    \
 	f(SYNC_READ,	__CEPH_OSD_OP(RD, DATA, 11),	"sync_read")	    \
 									    \
@@ -413,6 +416,9 @@ enum {
 	CEPH_OSD_FLAG_KNOWN_REDIR = 0x400000,  /* redirect bit is authoritative */
 	CEPH_OSD_FLAG_FULL_TRY =    0x800000,  /* try op despite full flag */
 	CEPH_OSD_FLAG_FULL_FORCE = 0x1000000,  /* force op despite full flag */
+	CEPH_OSD_FLAG_EC_DIRECT_READ = 0x10000000, /* EC read of one shard */
+	CEPH_OSD_FLAG_FAIL_ON_EAGAIN = 0x20000000, /* fail op on -EAGAIN */
+	CEPH_OSD_FLAG_FORCE_OSD = 0x40000000,  /* target OSD is forced */
 };
 
 enum {

-- 
Git-155)


