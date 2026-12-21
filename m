Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839562;
	b=Ku6cUiMgeyRtcUtUYTl8ObVoJNmJ0EnvsFVf7pvm78UE/w/JXL4YApvhsZZmh+p1K6go
	 QTMDXCXV0pdthQi9cF/W4hT0M1nz9slC2AvkT0tBWAj8gevV/YrYJjDxlkGIHytay6gph
	 rbh0EtsDWEFdsOgnYVQe9w6xNvkmMYCHIhrh0qMMWM1JKXt3503WUvfX1yOpEMmfTNSn7
	 5usvfYY+4hY3ajc8Q0wThzLTzKZdTB3lw1Tbm9nCj77Mxwc5AFlzuR7URXb8vgB+BTXwd
	 YEDhVd72x4bir+1Wuco8heV/vB2LYM+oNe+Mp8+gTEES6fR+BHizeiVZRAgdY3jLDpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
	b=MRZVv58zHWdwmCWbWc/PZ1lzP24238ueWWUTKkOB+mv8jgi5wkUbJshDqZQwTX0U9yPM
	 T9i2Swj8eJdF5uybpIpKQkaQtOw29x8SUFqcfFq1DKxyJVRG0dZo3M0xJu4J7CiqHBJWD
	 qreJCl0vzv9852Nj2ioohqATXqy2YlexFORwOkd8hYIawsOuqRneUi7aPfmh+zXqBd/m0
	 FpAGvolInWbbaQQxutE+DeWN/RAb6GWhAhRTgiXIogfeFvTAvcf5bh81Yfi04pJ0G6O38
	 p0FtSk7n2h1+QZyu4zujDZ2KHg3jlzb+xIy8m7PHBdMD8jLjaPD/wrYQ4hxu9+XM14A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A5606C840
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540A5606C840
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PhhvrldA
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso452895f8f.3
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839561; x=1798444361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=PhhvrldA4c+204zT+umG4O7fUsVL9yx/LOmuMgTtZektHf6eWbbSGNZ1PBHQPqq4pM
         gGsXFebcC4OvBY9NSpa//eRNIDAEZWeItVVZsQ0mHYIzBhE/VFy/s3SLhR63MdDwUKQS
         wvf9ljxXCGrznF6SBcwOlNZejI15SYMz0d0I72fT5RIkt2qOm0XVTfIYnCxnHRlldijg
         Wjk7469H46M4MoLDXxiHqWHkvNcStx8DCac+uNKiOYM+DjSFgE7nVFCznrXrX4JIG1/6
         YLkxl8tiz9ajissAmxvRrdF8uR7cusHSZWoysH2nvH6HPsFryEtxn94E05/JJUdtM415
         3Kwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839561; x=1798444361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PO7WQ5JD08dcTJmocjeO+74RYIvkhCJVF4HxzW64Mwc=;
        b=cCuMRPm+KQzT8IzWTZQaXLpOKxKSpfdvAsDEJYJGLKReS/QGAxbkW63yrMfDd/jABn
         qUJYb8ujGTQ/3v3O+wR4P3lET0I1FaEjCPkl4OgdMmw3tp5VxNnwnOy9aTXrzClEOoCp
         hiNir53WQaO8O+lPngK9RR3ZEcDDCkxlae1RRXDZrDV+LhXwF494YLX7vKY0wjCTALZc
         L/55KTFjW+Brlv9r12lj4LJBf3rAFMDKE4ToR/n60jyjhPrPzvNeXdEnMn8hQovtw6Vc
         8aMG0WSkxYtyhBnb0byvfbZ4bcBWFoXRSbAANTRtEKr+MEg4kpcr9Tovl/H2dXOVZbwT
         ECHg==
X-Forwarded-Encrypted: i=1; AL+hErGf500nXN/pSM6oLC5bcneQl1a71kvsASrWqAnR3vONhWuPD9QU07RvgZ9qoqQtmNV+mflTyYyRkg/o@vger.kernel.org
X-Gm-Message-State: AB4q+uGat15IN7ztAYR4J3FY9dKPTOg+Vlm0pHgcdfDvMGDHswjYQtJP
	8/LBJG6XKzDyeRmJAfINPtEzES9eOyw5lWlDZMsOpKVliojVPbLf8cqcEF9mIh/YG4k=
X-Gm-Gg: AZFdTZcQoiMjvFi5/XjWXxwKPTip9Jfl64kv3Du6QtzUve5qE0sdFQVHtqinHqxqAF+
	0CmqCtFXMUcY3+wol8LiK0KG6BIgP0RO1coFrHGTDpDYpMjanuqhH6vsq3dtIKbtoXlWv0dHoAT
	tDrxEm1uQnLd3SfCbBZnfVq5W+oyip/UnSOmY+j40SGpqWbnPj4q6jYuXTha74tO7vcuhHIY+tC
	zJ9GUE7hDkVa19VjF7YJWufxHlxmpa4+C2bGhXBKAy0sjdGaZH5xchbNmT3vwvB2RmCPIT3YB/8
	9NH/6eddnrRZJIHEonpifreUvZWYXj1ecQ6+r/E1qB7SZ4qaM2QgF6ADLiVh/MQOgv2niJAm2m6
	zsYsnGbBSSu8p8umFRqjDwYMo1F10zxE5RKtUcIt2t+4GkFGdCc6gBSOcGom4Yr5jRyzKUn/RPR
	GFhwKyQmDq53HJBR0QyoVBv3s0F5hLzBJkxy1t667knSojoVIvQLQZi2hqiSOV/kZfOC3Xh6gpi
	4aQk33vikdhk76KeYa6uMqJP+SMrP6USS56itpvfjrpy5VNLOwGF3lb1lnX3bzIrrKm4ie/fOWZ
	RI1OmeAaTNbMA+FRorsVc8w4b3IKZIBY1sXJOdcdpbbU2NKtviXjQDo0M2di2B7q6NksS9Z+HtQ
	lti/kfzNgrFzB82mepG+oxhhV3XdI+HM7BbvyfZ/ZGDRP9du6SNI=
X-Received: by 2002:a05:6000:1785:b0:4ef:a68a:49fb with SMTP id ffacd0b85a97d-4efa68a4adcmr5595556f8f.36.1797839560695;
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:40 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 21/64] ceph: drop a reply if its session was torn down meanwhile
Date: Mon, 21 Dec 2026 08:51:26 +0100
Message-ID: <20261221075220.308494-22-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
X-Mailing-List: ceph-devel@vger.kernel.org
List-Id: <ceph-devel.vger.kernel.org>
List-Post: <mailto:ceph-devel@vger.kernel.org>
List-Help: <mailto:ceph-devel+help@vger.kernel.org>
List-Subscribe: <mailto:ceph-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:ceph-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:ceph-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

handle_reply() releases mdsc->mutex after looking up the request and
takes s_mutex only later, before applying the reply.  If
ceph_mdsc_close_sessions() tears the session down in between, it has
already unregistered it and removed its caps, and ceph_fill_trace()
then adds caps to the dead session.  This becomes likely once a fenced
client stops waiting for the close replies before the teardown, as
replies may still be handled on other connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex:
cleanup_session_requests() reads req->r_target_inode under that lock,
but handle_reply() used to set it without any lock held.  For the same
reason, clear it under that lock before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- commit message: the teardown doesn't fail the requests yet

v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5a0ccfe6f802..2311d804334e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4213,6 +4213,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4327,7 +4328,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4339,6 +4340,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/*
+	 * ceph_mdsc_close_sessions() may have torn the session down.  The
+	 * target may still be I_NEW: nothing may wait for I_NEW under
+	 * mdsc->mutex.
+	 */
+	mutex_lock(&mdsc->mutex);
+	if (__verify_registered_session(mdsc, session) < 0)
+		err = -EIO;
+	/* the teardown reads it under mdsc->mutex */
+	req->r_target_inode = target;
+	mutex_unlock(&mdsc->mutex);
+	if (err < 0)
+		goto out_err;
+
 	/* snap trace */
 	realm = NULL;
 	if (rinfo->snapblob_len) {
@@ -4419,12 +4434,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
 	}
 out_err:
+	mutex_lock(&mdsc->mutex);
+	target = NULL;
 	if (unlikely(err && req->r_target_inode &&
 		     (inode_state_read_once(req->r_target_inode) & I_NEW))) {
-		iget_failed(req->r_target_inode);
+		target = req->r_target_inode;
 		req->r_target_inode = NULL;
 	}
-	mutex_lock(&mdsc->mutex);
 	if (!test_bit(CEPH_MDS_R_ABORTED, &req->r_req_flags)) {
 		if (err) {
 			req->r_err = err;
@@ -4436,6 +4452,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0

