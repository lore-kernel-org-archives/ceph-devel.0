Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797485336;
	b=R75Ueld4xcrEpPYEfHCkYh8XH21ZtZi73nyv67O8R0s1NnxarLA5oBcsaqksS5HHJMRp
	 FUxdgi+xAHGnwWeLVZlJ6019V36Ss/Iwd8HE7UHH1Ze7m0xU3vy504e2ja8egrD/dDVQI
	 m9xhooc4kJYvVhFeicfQM9xj+e142QRUXchDhponrC0XNHsiywj84A1nEvgyKp3D0Bn9i
	 VSRqDUZIwb2G72+8qmzG2Xk2uWRCI5zlMENi+Zz31XNwYLbcXfO44yotZw14Rfcb4bi2g
	 +RBrYS4QwOp6q4xdy4CL0jsVsGMmOR+Cd2Z42XDKtehAFWDljBF6YdM6aC9xWObjsYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485336;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ckZg9baK4ZQvWfeI2JlxtE0wIANLf3P4i6jV81hoeNs=;
	b=Va1FtcIZlcK4XNYIQolZ0EcRpfa82ISRPtdcus3XcAwLzIU82dAf5re1PJocF1qZUuMu
	 3j4o7tG1zMmwuNFO3Zj5sq0RCDcl6KZg/cHYAm3mZTwvlaM4+njkgOEe5bFmHGhKassVD
	 IwkuND1vDJJUBwSxj/MIA8axAoMRzVGQ4oP+Pl0fSTM9mc3oja2QLNL/lXwXm6n3xrer1
	 4DlzDUeD379k4pBkYirpOw1pSEgwuMMbJuRPEz2+SZ8n9iW1FUcNluzdYNJ3p0IUb3ZUX
	 sIeBBWVCudoH/tRz6bMmdRiBjWk+FzA5/YCkM1Lb3vlVsv92celVYba2b1uin2mHAkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8yvjM01;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82AA6606A337;
	Thu, 17 Dec 2026 05:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8yvjM01
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797485336;
	b=dXEyTUI2wewrZfjX9Q9kUCIAkeQSh35pUYHkIuMxbH4QOZIX7rPN9LloLMFyI2MN/+3F
	 A2j4/L+NRWYC9n8tFqqYDw1k+lyUtk1wf3V6/DseshMyeHM4SG737xIHX1wpD+xfdgLDK
	 QHmZjM5qc8DIKQiynT6Fkyc8TjIdlA2YyaEEWxgjpMtatKcZd6ccdiq/ua1HlSMhc08oF
	 Jqk7OPBkfw32cpQHleCkPe1V1JRidwVo3Tyh7g7IXwWCDNpdBx8jC6kIxDBHdg95FH1zW
	 tMTyGvxpoDo4vgsUarhWTICRM0t+csxx49pkW1xmhyc0GECKH4uIycHnm+joeCKFBaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797485336;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ckZg9baK4ZQvWfeI2JlxtE0wIANLf3P4i6jV81hoeNs=;
	b=sG7dWsycrKvghvPHvGJSKZ4Rwy3a53x6Cw1JkFrUeZMGp0tggFY6uCJbjAF27GyNxd3/
	 xzyiUT7yy4ALnI6bdn+o7OlQqJPSSlE07+s7tnoiuvUSTeavLyHPeTEtNOSMhbpQkMX+T
	 on1AWy1T/iJSSnUx17+hbPB3bL51et6Ij1dbxxyc8DNF3gSLAKySoAd5YlMmWz/Zw7jPy
	 Q85Y8AEmS0ELqXy9C8nVI4zQvwe6qegzSlNB9LtVOOnId7aW+YGpoFnUX1cx+zxH7un3e
	 9f2HYvjJoeYedul8h8c7ERxNNNLWPbYuH/Ar2EuwhOZWT6WEemid13hl5McJfbp4iwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F7131F01565;
	Thu, 17 Dec 2026 05:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485336;
	bh=ckZg9baK4ZQvWfeI2JlxtE0wIANLf3P4i6jV81hoeNs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=M8yvjM01dugZwCcZGh0ioqsrMZlMwtixGFFzHKZTOGj5qrtGoSdLFN6fEd/62rZOR
	 rdBBTiATHg21qm0lKwXWtyLcNEYg//8zKTMukhO50kddSZZv2bpK7Z4bNsW671pLEK
	 V/UtaNK7O/xAabj1TDjLcd/BlInESAeVT6x++obHRQGzDDZmzdcbCJqFVR7vj7qaI9
	 rZEXYhRt++Cy4WV/reRL5O6h+LaXTvD2D2NYBBhb849JIRiBHnEZk+PhvSvv506y98
	 tTZG3tZ+F+D6Clu8qOLSsk4IFt1Zz3f+DSaK4A5UfYZ9BYySG+lW+YY7arYc5K+B/a
	 fMAJ9wyXMQcKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E189854A99;
	Thu, 17 Dec 2026 05:28:54 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Thu, 17 Dec 2026 06:28:38 +0100
Subject: [PATCH 2/3] libceph: don't pass on an OSD reply result that can't
 be right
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
Message-Id: <20261217-ceph-osd-read-result-v1-2-7267069bd580@clyso.com>
References: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
In-Reply-To: <20261217-ceph-osd-read-result-v1-0-7267069bd580@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Xiubo Li <xiubo.li@clyso.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797485332; l=3704;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=KBi24CrfrV1F/HFvU3qMyKO8zW4Z6udMd1w5Il8hkFk=;
 b=ZiCKsjUab1yQt3B9G+ZlCENn2vsSQFEDvgXX7BEswc8/Novbu3dpJi5I0vzRa65byipAzP1uK
 lDf9gGY/oczDEcyYVvxUEGPpNmOCJjy8e3GPcqob8mC8oT9+6xBglQ7
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 7bit

From: Xiubo Li <xiubo.li@clyso.com>

handle_reply() passes a negative OSD result on as it is, and some
values no OSD sends trip assertions or reach the VFS:

 - -EIOCBQUEUED BUGs in new_sync_read(), and other kernel-internal
   codes reach userspace;
 - -EOLDSNAPC for an AIO read trips BUG_ON(!aio_req->write);
 - a value below -MAX_ERRNO makes read(2) return neither a count nor
   an error;
 - -EAGAIN for a request not sent to a replica trips a WARN_ON.

Fail the request with -EIO for -ERESTARTSYS and below, and for
-EOLDSNAPC without CEPH_OSD_FLAG_ORDERSNAP, which the client never
sets.  Keep resending on -EAGAIN, but warn instead of the WARN_ON.

Tested on a KASAN 7.4-rc2 kernel with a test-only hook that overrides
the result of an OSD reply:

  read, forced result      without this patch          with it
  O_DIRECT read(),         kernel BUG at               -EIO
   -EIOCBQUEUED            fs/read_write.c:494
  O_DIRECT readv, -5000    Python: "[Errno 0] Error"   -EIO
  AIO read, -EOLDSNAPC     kernel BUG at               -EIO
                           fs/ceph/file.c:1387
  O_DIRECT readv, -EAGAIN  WARNING, then 4096          4096, no WARNING

Fixes: 5be0389dac66 ("ceph: re-send AIO write request when getting -EOLDSNAP error")
Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
Cc: stable@vger.kernel.org
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 net/ceph/osd_client.c | 27 ++++++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
index 4f058e6c63b3..6ee58c30bcdc 100644
--- a/net/ceph/osd_client.c
+++ b/net/ceph/osd_client.c
@@ -3858,6 +3858,28 @@ static int decode_MOSDOpReply(const struct ceph_msg *msg, struct MOSDOpReply *m)
 
 static u64 sparse_data_requested(struct ceph_osd_request *req);
 
+/*
+ * The result of an OSD reply ends up in r_result, which the callers act
+ * on and pass up, to the VFS too.  Fail a request with -EIO instead of
+ * passing on a result no OSD sends for it: a kernel-internal error code
+ * (-ERESTARTSYS and below, which also covers anything below -MAX_ERRNO:
+ * the client sends no op that reports an offset that way), or
+ * -EOLDSNAPC for a request that didn't set CEPH_OSD_FLAG_ORDERSNAP.
+ */
+static int check_reply_result(struct ceph_osd *osd,
+			      struct ceph_osd_request *req, int result)
+{
+	if (result >= 0)
+		return result;
+	if (result > -ERESTARTSYS &&
+	    (result != -EOLDSNAPC || (req->r_flags & CEPH_OSD_FLAG_ORDERSNAP)))
+		return result;
+
+	pr_warn_ratelimited("osd%d tid %llu unexpected result %d\n",
+			    osd->o_osd, req->r_tid, result);
+	return -EIO;
+}
+
 /*
  * Handle MOSDOpReply.  Set ->r_result and call the callback if it is
  * specified.
@@ -3897,6 +3919,7 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		ceph_msg_dump(msg);
 		goto fail_request;
 	}
+	m.result = check_reply_result(osd, req, m.result);
 	dout("%s req %p tid %llu flags 0x%llx pgid %llu.%x epoch %u attempt %d v %u'%llu uv %llu\n",
 	     __func__, req, req->r_tid, m.flags, m.pgid.pool, m.pgid.seed,
 	     m.epoch, m.retry_attempt, le32_to_cpu(m.replay_version.epoch),
@@ -3944,7 +3967,9 @@ static void handle_reply(struct ceph_osd *osd, struct ceph_msg *msg)
 		 */
 		req->r_t.pgid.pool = 0;
 		req->r_t.pgid.seed = 0;
-		WARN_ON(!req->r_t.used_replica);
+		if (!req->r_t.used_replica)
+			pr_warn_ratelimited("osd%d tid %llu EAGAIN for a request that wasn't sent to a replica\n",
+					    osd->o_osd, req->r_tid);
 		req->r_flags &= ~(CEPH_OSD_FLAG_BALANCE_READS |
 				  CEPH_OSD_FLAG_LOCALIZE_READS);
 		req->r_tid = 0;

-- 
2.53.0


