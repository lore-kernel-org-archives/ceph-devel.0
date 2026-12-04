Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796343735;
	b=bqW97kCfS83ikhXV6lza/nxXk0Kz1AvcAyRrHFn+dJiNHu14gFIGOVpxbHD8k76FNRYa
	 /nZ+/68ZUcwb9hpCZU1q4vGHm/4qY5cSzt3YkWCmsY2zs0BosgeLwsh4bROVnSqUyBwzV
	 73b9bkzEPzi71+/9+tygHHOeFBCrXlAbKEmYmbAdOpQ4r7ZgWBLCKIj1mn/5lw5gwG0t9
	 Jpdmm+WMMitlx9IsFAnAAKDEn9oRyqnigjGiu7aGtHZgiWXHfVqDymhTfc60toZvg5tDW
	 d6xsdCgHvoPczhLrbDnMw6Q+O2bCYga5GHo3FlX1yfm0QLKvdo7w2Rns3zZc2FtIw/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343735;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=TM7Xc/mq3l1EA0lPHcj8DUXUEuLa+Rbddw3saSE5eRSEUtnAsqZ4hBwRkGM5SpVMzQdO
	 4anothdFHEulWWFpT1w3FF0gyf41p+jRHgn4t+Z31hvNIWUoMRi+tajFSEC/WI6irBwyC
	 unZr8JRtgdEYoivBd+Jz6Re9E6L6HXrKjv9Q3ZGUf7kFem+FLe2D2+3+nxleVyukPZC9c
	 0pjKCvRqb4dWNXjRzuARDwR/9Bt1sJubii08MvNCeZAxrT5VgPh3ZmM4qa8EXLGhRa8Cc
	 TyJcqJESMKMgiUW/BevziY9ZTUt0tuJPOM3ArnzfHRfb4LKAKIps52QDsMKNQ3vasrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLV8ikxg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A15606A338;
	Fri,  4 Dec 2026 00:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MLV8ikxg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796343735;
	b=VZRwREpU8jDJeA36lUW3t3IAM6fS3OCvMRbxJbvRxEHXe9UAnza/PGTfmXNyblssugVx
	 joGYEYOyyO3QafMiWngM6XaGGaR+JgDHrAASQwFieegJGni49qpMRFjFn+oRagSESSe91
	 G3DcKIo9jBHirY0m9lWulfhpLCRQMN7d5lBysPjthoiH928Lp7ZTxp00FZ5yBheu7aOFM
	 D5OnZs/QH6d8S8H4ncxgV4yPFgoUx3vPoFgR90gjGYTwL4nmocy7rR3zDcIG7XvwxHe/k
	 YW/sxp1rKnNbB6MaHFu3XDvjZ+Ncj8QeH3H9QgpgEgLSdvSTg9P0tOUKzde4zAc05pA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796343735;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	b=qT5QCcOuNxdUOmYSuv7FDFoAWKV+HR68cdpgQuejrqisuQGFGWgOqdaZC3iu1+BgOFUV
	 2brs/CIQjwGrmCqYnoeCyezy8qPIcNDUNwMBh5thCyU6WwVSRepOGwwKZNswwODmIeVRm
	 R8vk3nMSSbFmMO/mENrdk+DyBzwwxTkogH2JFrvYW2FZvl3httZmrqsxhMO+j2BRBxQd+
	 3QnbAZtbBlMeIaTwi4fq0IpwAHBC0hdDyBekEZo4PTClZm/+mtjQ8XxbFLWmQsTAixTNk
	 MCxVKHmRrpmpldx7a5OphP6vBMduWTrnNRp/gsiLDj+RehzT7ELo81COBK0o++a0tUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 019AB1F0092C;
	Fri,  4 Dec 2026 00:22:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796343735;
	bh=Y/L9f6aVME2xq6f4oi1qII07OHr+od3WfvCp62Y0Kw8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MLV8ikxgAiq2a7XEqLppkLZRCKT9MVvVAgsAm74Km9/8xu2XRfp9LABXS6VnWzdAU
	 Spv/FmIXMnXw12DNmEv/benUeGTh3JMdpLG9gv6vbgXFrJnwJNWU4JsMOPXR+sJV3C
	 lQRlV6CsfaNYQIyt/u/lMpVhWQ52uY2E5HefncayOgsxXDwFhFUzuGGOQJ1YYyDBu6
	 WF4nKG5vGjLev8Kvh/sVRYUJH0eU+u9ZeVJ3Xq8wTpLJTVjv+v/uHa9cDHdbMYDrCa
	 QjVo4OW/8GTizwtaEPzVpo7UrJnH3Faof1aDDEBNcMcGbHrYE8q5NWGEDXoEREPa8k
	 OweW+iUA8qKbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 847D24134C;
	Fri,  4 Dec 2026 00:22:13 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Fri, 04 Dec 2026 01:22:11 +0100
Subject: [PATCH 1/2] libceph: add the CMPEXT OSD op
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
Message-Id: <20261204-ceph-mmap-no-overwrite-v1-1-323689b39a29@clyso.com>
References: <20261204-ceph-mmap-no-overwrite-v1-0-323689b39a29@clyso.com>
In-Reply-To: <20261204-ceph-mmap-no-overwrite-v1-0-323689b39a29@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796343731; l=3606;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=xJ9DkqwzNjc0TxydwU313Ilbe3fQ1x5I1l1n4WlXggo=;
 b=+hJjzJsmr76MGt/x7QHtDaxFFR9mMH9PLVyLIpAiH7SWbH3uosoFLn5MNqOt8Edc5tLGC4o2G
 sj1rsOdwwAmB5z/rwbH0MfZgeLz5c4b1OpdQdKsjN2k3sCHxywwPv0G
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


