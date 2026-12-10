Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887652;
	b=H4VYDZHnH2RnS/MkpwGmpXPdmPq+/+lbtFewuWB7SCAIOOZAj6MaiXyvrmQWIs67E3xh
	 rTIJysdfsOQ+Z1oP+2EyyquilrasmHkTQz79F09TaXeQeV0TVs1iOVW/6vyGWRMUwE7yx
	 3vMq8njHzWQFCf3C1mP7/ZcWWHtoFlkjOUmH2xTEXAXC+vJVV+R7OrDFUncgSKwlsbied
	 Ewy3UtgwM+oZUWSBFcLVH7XTCXg/mw8IcfMkDEIGXMgDTgwjv4hRXqJmMHBt5ShCGq9pQ
	 gPko0SIGDB5pVklzr+e3JHXF+H+2SC0izxEYz1LTS9cccJfrRUG5wCi6nFqvHcXDniA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887652;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=c+fh2i3q8RbWiuOxStjRce8lIMDgJb9JJAFD2LX1W0oz7YU2VgWCUmg+DdbVHmi+he1J
	 0Ec1S5q1TrJVgF9FP0vb1SCkw86xvfncYIKYiVsE7nnBQ1fITOcvjgymyVdEYGYKfwlFu
	 Q7bD+ZaQIJLL/AkriURoTifAB2JIKts8XfU9f7C77B8a4VLfzcFvXdWwXyMSeLtZdqw5Z
	 koXETw4S0bubXj8JNJA0GRYNosVNbawyV2gtN9KGgjKO5i4e4ksm//e2MCFeouJ/GiQl5
	 rk7klV+Z2XUUqWCyEr08TtOc2vOvft/tyHB4gzIyiwNGfFTlTJYXBpPYJkl7SWFaX3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4ifYakh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C0A606A336;
	Thu, 10 Dec 2026 07:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k4ifYakh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796887652;
	b=0vlfd1GcUqUYDrngy2+vHw35ZOTkMZfhXXAcQ8aTAy+5gJJasjuV/gtTs0HgxYPLzmcN
	 xVHg6bMRtt6sbs5QQbxsWnXqz7l5uV8sHP9K5P0Xp7n5PVx5KpM7TX8ABftI+YZQNcdAe
	 mVNjjUSBfdhjU7yQyYi8117XYf878bd/N2PJ0VqaSI8SGfgHjAUlUTJAlwMScEq6YVrI3
	 yJCyS5lQMXVmO51epawZPxGn4FoAUNaDw8cB9gL/SifYL1CTANu2XffAIXJ0Ht9iEqhlr
	 q0wA/G281Sc5lj7u8augpY0VGAEMKY7eIUiMTphvnGpQJ53dxrOB2d+fVjqLvSzenBg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796887652;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=PvPw7RQViSTYWYZButTFm97dkgD9HcEGGGfQoJybrjaXYYzIWFPEL7vdtlliG60z3o+n
	 CKf+1v2LW5OCxGEx7saH4uvYSFhKojCsvcqSENBX57rLZDJrpxLS5EyrUke0+FE2c7mVF
	 DjRUjSM+VLEjSWvMQ3m28XE9BVt4BDHPZizs1g5uPEhqfhdw4E+zJvd0GZ0PEAw/gkFhy
	 7FI45eYq8IEbkgeoYZ5SzGjHB9pIDikGXTjpY+S9/c8rkMbFBeScGpQ2nK7VopyH34Yi+
	 PU9OU+MSC6QV+KdWadTKevRkxu2twLIZOfEkqbfyN/7zrm8KzXWSq5yHLEzFgc1uNZg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71A1B1F00A04;
	Thu, 10 Dec 2026 07:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796887652;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=k4ifYakhiTdOwlnuDRiI8SsCo3UAykHu1zS7t4kF9nAqbPLQ0P05yXfrNOkoVIzhV
	 dTFQsKl7Tw49esmohtEo5U9TwsvCNQUE5nJgm2RvRUgBGZ44w3n2feGdnuVhx4ld76
	 J7cqOPEgajsyQU9N20MPLTfwi1FACOzmCDhH1lCeadm843GnrV2OyM/AWGIzVFFFst
	 aD7ZMlqssN5GxBJ5ZtOwo6i4mUEJEOtzphPn6YzlJV1+WNYveneKYTntDFC0irYTgy
	 f5nBEmMat+y+9XlU6lgrIu7OQXi7tM+4NjWl9DaelHLj6tJYyzvSC7cwBNcxWZYcHD
	 UCyuxF3dJvUWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F29A151E54;
	Thu, 10 Dec 2026 07:27:30 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 10 Dec 2026 08:27:27 +0100
Subject: [PATCH v3 2/3] libceph: add the CMPEXT OSD op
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
Message-Id: <20261210-ceph-mmap-no-overwrite-v3-2-260336a2ba7d@clyso.com>
References: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
In-Reply-To: <20261210-ceph-mmap-no-overwrite-v3-0-260336a2ba7d@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796887648; l=3606;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=xJ9DkqwzNjc0TxydwU313Ilbe3fQ1x5I1l1n4WlXggo=;
 b=md+jQ0tR5dtATBXIqoU9BsbuMPxl1mmzijIGifr6dpbiv9xvPhYVcAxLCii8Xv8czcpha9/tb
 8TbR9W5e+bnDCpmoQK6wKOoslgh9fvBdqSL2u98YsL8jrjCjg3qujeX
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


