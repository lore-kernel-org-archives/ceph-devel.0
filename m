Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468226;
	b=UCbh8Rqjze10pauCTIn5JU8NRUQjl+cJyaKJqwbfyIYbIjrot2oU/A3f6BQGXrX/oJ/K
	 sdvoCfPZJ9QSqoUPYQn+QO1g/T2HCGOUCDr0zPPeKCsKGb1X+S+jzZEK3pqOIG+Zmp5A0
	 gtlZFyn4CIX7UfgzeZObj0LkUMEm9hfTuIN1bKyIpYw4VIMrR4ECPcgQX3Qevblo7dIPe
	 jsHiS5DTbjH5hToLVJ2Hzv4mAsirSmm2nklRonUWOxz7WlstmocwC8UojPWN6qkAY8SKK
	 S9wTgVyEGvMwBSd5x7im2P977eN9e5BF7bSku2Rw74eLZ+XPsiAf9gkcWIG21uPyYQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468226;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=2UElScz++yOnHsf+m6km4l7VyuBb/aq1GDkY/GIOiGKdGnO4eXoiyV8ALUII1k9bwTbA
	 li2LPQugrpNm/hP9FpUtE1go7feKV3Y8PMwIp0Ixdtdu+pGEAnyrKH74oLvjsBm3oT5mt
	 6pMLCJhkE2A772gyabVFYu1TWko1FgW8T4CbE2lPBlStgDdBG9Bc6Sg6mQ96jMu2ifZEo
	 +2RFGi4So/VBIl/65pXAt8s7LX2X2QYRcag9PyY84//SvetaiZwnVPEeqTMhij6CktgWD
	 rv/lO/DkjM6k5urRGyvw/7HNnJl1p+WyfvT/xcx8vBPS7q+KIb+6okWNGJ7WlmYuXSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PChEcAqQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B284F606A332;
	Sat,  5 Dec 2026 10:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PChEcAqQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796468226;
	b=vBe6qnf312edDM/wJ8B0Ik10EmE+DNZ5De89VxC1My+OhBp01Hav644vVDZtlmjOXV1X
	 YalREid+lTSnN68tFvjfEjgaOVDrkrTwdSH7AGi09LH+PEiwWA1o4QoZvHczlKEuDmwfg
	 4Ag2XenzWLv8Bnoi8SQvvo3Koug/zIvvFKR3X/YrkbSYwuK9j3VLeYdDU4VF7Ni2cEag2
	 1s2mT6WwoENOs+M4eE9BJWghezxTCwkMsRkTKst4lIGEqyepgh/yl7L0tU0aVB9TA28rC
	 Jxtp/UJr3umgueH7/COedDkI2OyMkC5ixBjGFGfKsMFdaykz2wXTOjqOwlkFYT6tI5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796468226;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=o3WJuaP+Ip2trxAVEXmBm/WH5JXuX9UH4T5vihVyELZrl0Lw/A0csM4E9G1ShzzDqLdO
	 HfuBOdvsIhPeoI1l13u1ryGvNo/WG8znP3+iN4jVCrpoqkRnwaFHKaKtFzdoVLhJDsq6z
	 cjYjr4SVpdd4jutxe0+B7hH9k2bunpCG79rMqHStBlnG42GEU0DI3NRpELJDRUIn2gM2t
	 Krra1YYN23RPN2ZO5G9rJjgcRs7eTNaYfYJZ4g40/7si7GnK97Uwq2E7wxqaz1qWncYyy
	 PaWxa2YJFxfClN2mVcaP0QEt1eEMDJbSpS2QgPrdrhi0w6Xn1Jy/ilUFfd28w2Q6grQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E60D61F00A07;
	Sat,  5 Dec 2026 10:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796468226;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PChEcAqQmDB8er9lVxwg0b2mOfnp0DVyf9iUMKYqRZ3iDcLofsHeeSWj4OLVUZoio
	 DRUQ2nUI5qdpX9OttffNumnrn2u3p5qU+D0ds7spqKY7YMD0gkttRcVvHvXTQ7QCwP
	 PmFzUEueUsUA7KzWXKiuOqDHR6UVBUMisHF3vcj0mqeNqecMxoe9au2xuRdyfyYjQt
	 q+0yKyUHnFrqn81+XL+WM+mSk4jz8oCpsIxllRFUcLlkfieQxDrJjXf0XbAKg4aS/v
	 DhbZzvsYKi+AU6xeeO2t8X/EZXscw97q5G36fCQkFpS3K5s0LB8Oyx9ncM4wAAvPOh
	 gcBiApSlWz2Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75539502D8;
	Sat,  5 Dec 2026 10:57:05 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Sat, 05 Dec 2026 11:57:02 +0100
Subject: [PATCH v2 1/2] libceph: add the CMPEXT OSD op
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
Message-Id: <20261205-ceph-mmap-no-overwrite-v2-1-c57e78bb1ad1@clyso.com>
References: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
In-Reply-To: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796468223; l=3606;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=xJ9DkqwzNjc0TxydwU313Ilbe3fQ1x5I1l1n4WlXggo=;
 b=cmtOH0eoW17u49MNdwJ6GRr2Z+lEKITpbd69SfDQjp4f/yAzEXqdPayz+TH9aoLuRApp/MX0n
 cbtRWUK4N1MBOkjaeUoxNl4IYauss+y8SicWU6BOVT6HHPf4XklSsLb
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

CMPEXT compares an extent of an object with the data it carries and
fails, with -MAX_ERRNO - <offset of the first mismatch>, if they differ.
Bytes beyond the end of the object compare as zeros.  Placed before a
WRITE in the same request, it makes that write conditional: the OSD
applies the request as a whole or not at all.

Add the op code, and let osd_req_op_extent_init() set it up as an
extent op whose data goes out with the request, like a WRITE.

Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 include/linux/ceph/rados.h |  1 +
 net/ceph/osd_client.c      | 10 ++++++++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/include/linux/ceph/rados.h b/include/linux/ceph/rados.h
index 5b5c33845301..697e98270108 100644
--- a/include/linux/ceph/rados.h
+++ b/include/linux/ceph/rados.h
@@ -268,6 +268,7 @@ extern const char *ceph_osd_state_name(int s);
 	f(UNDIRTY,	__CEPH_OSD_OP(WR, DATA, 28),	"undirty")	    \
 	f(ISDIRTY,	__CEPH_OSD_OP(RD, DATA, 29),	"isdirty")	    \
 	f(COPY_GET,	__CEPH_OSD_OP(RD, DATA, 30),	"copy-get")	    \
+	f(CMPEXT,	__CEPH_OSD_OP(RD, DATA, 32),	"cmpext")	    \
 	f(CACHE_FLUSH,	__CEPH_OSD_OP(CACHE, DATA, 31),	"cache-flush")	    \
 	f(CACHE_EVICT,	__CEPH_OSD_OP(CACHE, DATA, 32),	"cache-evict")	    \
 	f(CACHE_TRY_FLUSH, __CEPH_OSD_OP(CACHE, DATA, 33), "cache-try-flush") \
diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 22a793a4bdc8..ffbb0adb8924 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -383,6 +383,7 @@ static void osd_req_op_data_release(struct ceph_osd_request *osd_req,
 	case CEPH_OSD_OP_SPARSE_READ:
 	case CEPH_OSD_OP_WRITE:
 	case CEPH_OSD_OP_WRITEFULL:
+	case CEPH_OSD_OP_CMPEXT:
 		kfree(op->extent.sparse_ext);
 		ceph_osd_data_release(&op->extent.osd_data);
 		break;
@@ -665,6 +666,7 @@ static void get_num_data_items(struct ceph_osd_request *req,
 		/* request */
 		case CEPH_OSD_OP_WRITE:
 		case CEPH_OSD_OP_WRITEFULL:
+		case CEPH_OSD_OP_CMPEXT:
 		case CEPH_OSD_OP_SETXATTR:
 		case CEPH_OSD_OP_CMPXATTR:
 		case CEPH_OSD_OP_NOTIFY_ACK:
@@ -745,13 +747,15 @@ void osd_req_op_extent_init(struct ceph_osd_request *osd_req,
 
 	BUG_ON(opcode != CEPH_OSD_OP_READ && opcode != CEPH_OSD_OP_WRITE &&
 	       opcode != CEPH_OSD_OP_WRITEFULL && opcode != CEPH_OSD_OP_ZERO &&
-	       opcode != CEPH_OSD_OP_TRUNCATE && opcode != CEPH_OSD_OP_SPARSE_READ);
+	       opcode != CEPH_OSD_OP_TRUNCATE && opcode != CEPH_OSD_OP_SPARSE_READ &&
+	       opcode != CEPH_OSD_OP_CMPEXT);
 
 	op->extent.offset = offset;
 	op->extent.length = length;
 	op->extent.truncate_size = truncate_size;
 	op->extent.truncate_seq = truncate_seq;
-	if (opcode == CEPH_OSD_OP_WRITE || opcode == CEPH_OSD_OP_WRITEFULL)
+	if (opcode == CEPH_OSD_OP_WRITE || opcode == CEPH_OSD_OP_WRITEFULL ||
+	    opcode == CEPH_OSD_OP_CMPEXT)
 		payload_len += length;
 
 	op->indata_len = payload_len;
@@ -977,6 +981,7 @@ static u32 osd_req_encode_op(struct ceph_osd_op *dst,
 	case CEPH_OSD_OP_WRITEFULL:
 	case CEPH_OSD_OP_ZERO:
 	case CEPH_OSD_OP_TRUNCATE:
+	case CEPH_OSD_OP_CMPEXT:
 		dst->extent.offset = cpu_to_le64(src->extent.offset);
 		dst->extent.length = cpu_to_le64(src->extent.length);
 		dst->extent.truncate_size =
@@ -2057,6 +2062,7 @@ static void setup_request_data(struct ceph_osd_request *req)
 		/* request */
 		case CEPH_OSD_OP_WRITE:
 		case CEPH_OSD_OP_WRITEFULL:
+		case CEPH_OSD_OP_CMPEXT:
 			WARN_ON(op->indata_len != op->extent.length);
 			ceph_osdc_msg_data_add(request_msg,
 					       &op->extent.osd_data);

-- 
2.53.0


