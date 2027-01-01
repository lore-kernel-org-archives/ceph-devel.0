Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798846839;
	b=0wVjhVW2IXkEG2SzY+lGKtKqwV4KimEeFFdPqJAAOwUT+yGJdpI6Tkg8lk3c3c7O0X/D
	 8bC44vZsU3lAy3VOhBT6lfW0GKrwTSr13xQ6j+K8lutewjkveA62iiamPTzfABDqLquSa
	 mHt732kRgb/dvxb6bM2/YWsEcXf2y3lv6yiR1I+jAGztFXAVbk/Nu8YLLZdo/CRtf1GAu
	 TXpF0uLL72y7RePBeluuZfeKZBwbpQBDrRsNubWXEhpLH8Vk94BeRkqO29Elecf4bGew+
	 +j2zq4YHaINv4fVI2a3WsI6am8Zt53hVKmNL+ygE2nnHmTnNQ402rbSslkeQHYOtF1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798846839;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a3JVGJI/djgyhuaQadymQZgUKV8tcxcNYGVTN4niJa0=;
	b=U/VzARtL2QUz3Z8bHMFzlNXf/ZwcQIqi+3mekoJSx2UhRhXVgDY/bdAyW7bkBvro5RgV
	 bDAfli8YTAkeZWMhhuCNeA1d/24/1XaeydvD4iBJzfuQ1wzqE6PJTYRVNcqpX4VsSZTWv
	 gNJeCHQ/0YzKYmXjy9hby5zxmahSs1+s8HmjJU9n1aIPcmNlujGkQtgses1LtxJq81+Ux
	 YZ/alOsYOI9gtM6DV8ALNNN9aowJ95byjrZQXIhbrs5TvpI0GRWSb71c6AYGPBIG7jBQH
	 +P4IiePf7QcmV6TWdDiC0bFBbrdoFqEyUqofrfntgy9StBcNvtRnFG9Suse0bNhsWFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNrbvC2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA316606A683;
	Fri,  1 Jan 2027 23:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNrbvC2a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798846839;
	b=xFWbk1Yr7w+nnBDJhTcYkpt5pNVFtnUgp2qHxURULEJdiDjmCsuHv+qe55FqBda5vFOE
	 1W/1YHRocH4Y7V9xszNtIsKtXBfVQVoQo70W82PUvQaYte574yFGY5rF8E1dDvezYLtXs
	 oO9rZTvyz8VKI4rYFnMkITreNpmRUONfVYbM/N5jLY5S7hlvXMMcMNAu3Xdk/foIAn6Hx
	 0XmFFhUphUFxiAx6xRiDF4d0KAmc/IBUJil76LZW6qODLxoFWTbz2hluQRlby6tq9b6AS
	 /B1sMJzgVpaex5sBmv53DQ9fRj+G2mUkpS6jAqObVOTRy07m+UBDcSlhazXMn6eMprQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846839;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=a3JVGJI/djgyhuaQadymQZgUKV8tcxcNYGVTN4niJa0=;
	b=ejm7kZSL5GJ0UfPUhlDYki3xVstfsiL0tnB1i2VfVkMcqn+lOumfRWsGiMKlvCdMhHzS
	 3sS0W/zMYzE8tbEQSl0azNPzEyqX0UEEN1C5zKK3vKyLM9CDug6WxSnQ2oKCyDIHXeA5l
	 D2Kuj4T2g3UU/vYotnpAxGDG3tOkN0FbVEuXLBeILkBnGJZ89iFZ1vFJ+p2YCnm4XvrIM
	 o4I5jYzC7DaZzMqYmiFxcLPcLqVJ0sKae61hZFVO+LnThhaJfS+flOgp4xDikrVeAofff
	 C4NivL4S4Pof2tY/rO7JLMb03r4s/UaZNTDI008wnYpxIcFY8RF2KXmwOZI/dmisYgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A7C31F000C4;
	Fri,  1 Jan 2027 23:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798846839;
	bh=a3JVGJI/djgyhuaQadymQZgUKV8tcxcNYGVTN4niJa0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KNrbvC2aOyyrXqD5Kd7P4mAuZnFJRytT2Rl4HWKqc9N8BcbW3uBUIkI4PnN5qji2w
	 5pDvn9tIhDmGAbxPbSEItKbMKn3iubnCZSV7mDec3i5789DIBSiA7pwwlC/L6v3SYI
	 81BtVkOAf+DISG1mVnMnnqSfT93MSfAwYicD1s3DoKGABKJILc0u5QF+oFC8nmI8au
	 aphAh7NqlYhX3R8B9dbg0g5fA1LvLvvevD0Ki2D23IBMw2jocZ5WMpB8mf/Wq8c4WG
	 o/b5AVY5vv6be0HphZzPfdvb3WBLhOxB3wyRGobv52jpc/0BX0FHS57U74iv46dZXc
	 S4p5Tc3vbiSSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A9E3359372;
	Fri,  1 Jan 2027 23:40:38 +0000 (UTC)
From: Alex Ainscow via B4 Relay <devnull+aainscow.uk.ibm.com@kernel.org>
Date: Fri, 01 Jan 2027 23:40:25 +0000
Subject: [PATCH 1/6] libceph: define CRUSH MSR rule opcodes, types and map
 tunables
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
Message-Id: <20270101-libceph-crush-msr-v1-1-6ac953081b7b@uk.ibm.com>
References: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
In-Reply-To: <20270101-libceph-crush-msr-v1-0-6ac953081b7b@uk.ibm.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Xiubo Li <xiubo.li@clyso.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Alejandro Pacheco <ale@alepacheco.dev>, ceph-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alex Ainscow <aainscow@uk.ibm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798846836; l=1970;
 i=aainscow@uk.ibm.com; s=20261119; h=from:subject:message-id;
 bh=yYlMMYacY0SEJJLACdl/yRsQvHuE1ejVkVtALNV4u1s=;
 b=x/1V6aMHKp4Hy1YB4oGJnzfRFThWGRJWrvbAZ5EMTBw5TsYKpWh2NC2CTUrAGNzfs5ENwYReY
 BZBXg38k/wUAiLvqre90+W1BPxq1rUa1NvXJYQRBsjasDmQJPJvhoUA
X-Developer-Key: i=aainscow@uk.ibm.com; a=ed25519;
 pk=VlrkYHn/ahAgYEx7wjI3JQeBO/6/uCw4k8oYcEnn6dE=
X-Endpoint-Received: by B4 Relay for aainscow@uk.ibm.com/20261119 with
 auth_id=1568
X-Original-From: Alex Ainscow <aainscow@uk.ibm.com>
Reply-To: aainscow@uk.ibm.com
Content-Transfer-Encoding: 7bit

From: Alex Ainscow <aainscow@uk.ibm.com>

CRUSH multi-step-retry (MSR) rules, used by erasure-coded and stretch
placement, add three rule step opcodes (SET_MSR_DESCENTS,
SET_MSR_COLLISION_TRIES, CHOOSE_MSR), two rule types (MSR_FIRSTN,
MSR_INDEP) and two crush_map tunables (msr_descents, msr_collision_tries).
Define them in crush.h to match the userspace CRUSH; the decoder
(osdmap.c) and the mapper follow in later patches.

Written with the help of Claude Code, an AI coding assistant.

Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
---
 include/linux/crush/crush.h | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/include/linux/crush/crush.h b/include/linux/crush/crush.h
index 7d243b9b1093..8e52fe745a5f 100644
--- a/include/linux/crush/crush.h
+++ b/include/linux/crush/crush.h
@@ -62,7 +62,13 @@ enum {
 	CRUSH_RULE_SET_CHOOSE_LOCAL_TRIES = 10,
 	CRUSH_RULE_SET_CHOOSE_LOCAL_FALLBACK_TRIES = 11,
 	CRUSH_RULE_SET_CHOOSELEAF_VARY_R = 12,
-	CRUSH_RULE_SET_CHOOSELEAF_STABLE = 13
+	CRUSH_RULE_SET_CHOOSELEAF_STABLE = 13,
+
+	CRUSH_RULE_SET_MSR_DESCENTS = 14,
+	CRUSH_RULE_SET_MSR_COLLISION_TRIES = 15,
+
+	/* choose variant without FIRSTN|INDEP */
+	CRUSH_RULE_CHOOSE_MSR = 16
 };
 
 /*
@@ -95,6 +101,13 @@ struct crush_rule {
 
 
 
+enum crush_rule_type {
+	CRUSH_RULE_TYPE_REPLICATED = 1,
+	CRUSH_RULE_TYPE_ERASURE = 3,
+	CRUSH_RULE_TYPE_MSR_FIRSTN = 4,
+	CRUSH_RULE_TYPE_MSR_INDEP = 5
+};
+
 /*
  * A bucket is a named container of other items (either devices or
  * other buckets).  Items within a bucket are chosen using one of a
@@ -268,6 +281,11 @@ struct crush_map {
 	 * device fails. */
 	__u8 chooseleaf_stable;
 
+	/* total descents for MSR rules */
+	__u32 msr_descents;
+	/* local collision retries for MSR rules */
+	__u32 msr_collision_tries;
+
 	/*
 	 * This value is calculated after decode or construction by
 	 * the builder. It is exposed here (rather than having a

-- 
Git-155)


