Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955800;
	b=AnFid6E9mqkOxIO8Io+nICDt8Y4Q/Daa9pWHzRpSU/zMMu0szAEMWk3tkk4Lndf1q9Im
	 jWaNRfh149Z5M++cddbFdqfFnzV+iyeD8n7O8y6j5cH0QhNpekBGDdX5fia0YPYYMGqqm
	 eD2Sh9Tj/qUaEZjE7sG4+CWyNDhcNueq3u/qOd8koNxYcNYPAzZdQPE4c0gKVNOSGXu+5
	 0JeRvpZyqtlFIqdx959yzPvU6stt9rpkbfpa7/wxqoMoyI7tXwVcGuszJTcNuuupbNp0B
	 n3rnqKrhCnqaxstQAPFOo7+Mx/LI/sIo1h30HfOhKAV+SVYcclG/TbLJzbXaEYbP9sw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955800;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	b=rQiz+p6FVD1IKiC+epuIooAoh76POw9EqL/XQ7bqOjpn9oHYIbY7AJODlfPtWPjZMu13
	 ixixlB3jkoY+KWPX5TzsTVJdaJ03NRUKTz/hxQVFdEU81TXlPFSWW6MUYohdbS/uG4pIm
	 jwpLEoth1XfPBTTbxxBmGrX1D7emK/7K6TC0qfdMKzqmYLKEhwjsMg5OqAfGTJXmZOENK
	 Y3jWLM24zBHx+TmWALoUBA4TBa6wLQ302yLv+ZXLsHtY8aMNecICwIAeUCFdUxq49uBkP
	 0nzCpTa4wLE59Ip64rUAqEm0oE6ukC5oW/VgYLDnn23NbTbdUJKceogT3EQAHEZgFug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvBA9gxs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF62606EF16;
	Tue, 22 Dec 2026 16:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvBA9gxs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797955800;
	b=Az5/mF0tpSBS5OcYMtkTgq5/NSjYQu3HjumdvuYVsN6MlMUKh+3ipjRusiaZTTCc/hi5
	 M28pOab1OkB5/x5LaUG1qUSR3BKmXHO+jaJp0fpZ8MYmadNpcwGGXk6Ak5YiRJrrMVqGi
	 QzxtaGkTE1rhTWaUGrNt3Qp8wwBO8Ob7qyT/FF+Fi+flS+kq0GW+IQLSVOQ01AjZJGrWv
	 7jhHNOAnE9GEXgeaC5qR2zX3C6U1V8nuSuxZIqaRYfBR/VoPnRNn6Ic3KrRDeJxoxaA0C
	 pwYEU9ALZK2S21K6kVt7kzkrWLNf9WnD9WC2NCfVzzMEyO4xPlTBhmivG4NNhtIT/xQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797955800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	b=OhAIhR7A4DxaIdE3q3MOWLL3VWIezpL0BgIH4RnYG1jPFCHLwHa+wfO0DmYdW6btK3X6
	 otNmtiY4yp77xtld82VDTL88FD0z8MhuAcfpI3FKD1I/Q1veLdaXm60ubsXrD13JLSYzf
	 ScSx7YPWy/0Cw6GTsKd0P3DkAQ2VadGgHJidmqJYTFRQeZ0v7z/XCG6Gl9MagUYaDn07l
	 1k8pyXRRIJRb4rMXnb1iHTEevYU9e6eJ1o21MpGYpQlgZuGny59JMN56fQJpih+wIREZq
	 zkZpB4BNkynYNuygwkQ0oSvMyYnWXl188eaxZ15bPYRQQ5zzR0oWVJ/6vTF9n7k/pgw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DA2D1F01546;
	Tue, 22 Dec 2026 16:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955800;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VvBA9gxsHLks7ls8m3WMDTCZhSfzFc6CysY6PaAX/Vz1HH185+LRjD5BEqA2ZDYRn
	 /d6nM5NW3I14pHP59cV7VgIZHr+3MT7lax0+1C59L8VjlBpupn7uYHdzMTC9YvoonY
	 9MhNtkD3rxsv+xSGIhO9lPY6IYIustXadATy5aLlbWybmjkfiuecBP2ZkjkuRzoO4l
	 1RYKDqcBfQnghZYaLMlBlKK+dLh2vSXf0lm+lehHr23yL0mguZsDO5WnUYgLGx0kdY
	 GeQgiqJKKPCL7SV7WRo4x0yTfSzEDchxJsoaZIJHh5HHe2wzOdfnxP9rraNvkeSILU
	 gBFNfIlDtlDFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A759C568B2;
	Tue, 22 Dec 2026 16:09:50 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Tue, 22 Dec 2026 16:08:17 +0000
Subject: [PATCH v3 16/30] libceph: add GET_INTERNAL_VERSIONS_V2 op and EC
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
Message-Id: <20261222-libceph-ec-direct-reads-pool-migration-v3-16-a0d2eba46bc1@uk.ibm.com>
References: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
In-Reply-To: <20261222-libceph-ec-direct-reads-pool-migration-v3-0-a0d2eba46bc1@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797955784; l=1752;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=6/ABn3rI4uDa06xX8PAsDneDlBI/mAVIrrMYrBbffT8=;
 b=LTBIHBujlsdXkUUFuhzMv+rLFKfavb3ScrzOYsB5C0u8BUs3h8pKWtI4CwfPbGniAJzD2wrBW
 xPGoxLCdAt0CwpTbTMSOYo8TGcgfAQ9FqMYVUpJtJ4ZynlRRsBhvJ/k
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

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>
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


