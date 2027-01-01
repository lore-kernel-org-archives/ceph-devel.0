Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827597;
	b=MAFJJkhEFU/2xEVwdGmfOSD5lEXeMoKj4JX2LyILkNUCoTwVkPm+nOVJkEsYvQD1bZCX
	 N7zlLwG/7WNWKkxQ50aG2jgtyNZM5Vp9TW/N6FFpBxEdOE40V17V7DhA4h0rAB6+E83DF
	 qO0tIk813C6wfWtssuHbx11McRZ8zMuhBeifK2K0pbyQDUjINwYLZ+jvm6GVdq9usidvM
	 590iv5hqgl05TFldzy5EoF4/wJgxHj6Kr1yQdNr/yu9SNYWDqgR6A9jwFhTfrKaxuiW/Z
	 wefvlzNYpYEanxHSC0utD25aRvHhGrJgV0dzAalKJPYi0O1p1I7JuW2xA3CNgBPBomQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827597;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	b=PH2dgde0XwkjLm9xcoYRdowed/Lh4E3ALYAh4apTUDR/Cvm/XQ88uXfO+dAsZO20t1Ew
	 YZcV6BqWJIjUAHlHGqFSb81tx1BgsE3pMsgE3c4jWMhb5x2QH7VBJG7EXTSEXLTKkhLBQ
	 aCo8ZkcZeg0azkEUP50C9lycLmM5C0+AVJUo29nnzDMXmaYIN06JIZnwSDtP1Xy+N2Fgd
	 fmiSZl9NOJGB3Cmrjl5/FMSCddpwFPLJDCM1153AfsRXy7DWPqzpbTtD9pCA/wNT77dgS
	 vESEKq9ZaZoKCA2nvLkmuTeqic8wFOogpMXbgs781kPpY/XoklYvh+82rbA+HG+iEmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBPGPawF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C71560A2638;
	Fri,  1 Jan 2027 18:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBPGPawF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798827596;
	b=SWL88vLzOLMon3P9ku8BF8aSrc+qpfSFXzyFVhf1OnZ1QMshZ8JOTY+zHi0hNRo+3VR6
	 A/Dgu1dKx7AHWG9s5TrtdNI28vPXO4Gxoqv5Oq2mMe5Ifu8qOL8fCdSfaZhxuLeCahBsQ
	 nSPFVPycvnyL9h9bhZwkM683ICA3hGZc8C0bwTIIHlQ3zuNumR4GvMgalkOYkn9tUq6Ny
	 uL3DXXV+VKjEwWdtzEEOkH78UghlNZIMcAiQk17IN3WdzoJL8dnyQt9ctU6Be/LTGfuAL
	 wDpso4jQq7AltPk6j6bEi9s+DiHLzj2MMtdYKalNmy/eztJWkAs7wm9E7e1jlO+ZMBQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827596;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	b=zH60+TMIPCiV/yjGIngb0XGSqduAIREJy0rJypbNEBtujkb8j/YGXpXdthe4gBZPhVQ3
	 YGFaGtn6yqFpTVYE38IeI6wirha8JOSV5Bb9g6z2SmrFFHhqpPiz87OQ7dztcWGLhWM3L
	 ALSdbLTe3P5s0iat42klOjC2uqUKoSMYYamfKeHj2WBv71dAE3DqnCouAoZlDwUFB+zmU
	 M5IylYCKs+creMO3+M5y7aTPLTWQvk4VUTH6zVy3P0V35AHX3hcCxD/PPawvHupLaHq9U
	 Zp5Z9tm47KXLc1kClaxHDQTMO/r20WgEApAnc4CvSMl1ravohcoaP733Y5FxJdaAbUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB31B1F0093C;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798827596;
	bh=Vii+NZaF38bKN64cT+SrTLhfEht2+XsTyZWEmZuh6Y0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBPGPawFXzwu8hmKM3Af/7oXjyozfDXoihsxjUTtsVFGKX0jL3De3ov7B6ZhSAPl5
	 /+lywSMVozgnUZlx+1HeJWjzGwLutN5Yn+uvKrLNvUvJVGA/Q0MhV2qhACfCdqh9Jg
	 7BXNE2Ahk0HOuC2OscYu2Wf2Bv/jB9K8FJQ7UJshDpDcsTamXeXGXpqfMCfo6ZRidY
	 TXTCY1NUW61k6kMvbVuZtQXVR4ek5zLdfZaDwOR03J7q6WqRV+GyTqWPqibaCWicgN
	 p5v7X3Iwmenv+L4bAG4+WNnEYNADadKtI8qYD3SUvm8eFGqq+XrwyYPeErjyl1SWuH
	 HpBfIoX0igRcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8053855149;
	Fri,  1 Jan 2027 18:19:55 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 18:19:43 +0000
Subject: [PATCH v4 16/30] libceph: add GET_INTERNAL_VERSIONS_V2 op and EC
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
Message-Id: <20270101-libceph-ec-direct-reads-pool-migration-v4-16-21712ffd582b@uk.ibm.com>
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alejandro Pacheco <ale@alepacheco.dev>, 
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, 
 Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798827588; l=1752;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=6/ABn3rI4uDa06xX8PAsDneDlBI/mAVIrrMYrBbffT8=;
 b=DYQnac4ObSdZsGNmqFfJKKatjTrOMjl8SSZpg1sruS56H7mNMjq0S6iJIAx3bTwoW0H8aN9iF
 4b7y+wmoqNQAL5ZayBKBSslkuIqjwargUArT4IEFAruF84oG8ON7E0L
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


