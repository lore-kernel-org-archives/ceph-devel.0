Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596748;
	b=gYi6ecBfEs/J5Q8oF5pHvCNgrabuu+rpZoGH+tiFN4VM6JE8iIv2pl5hDdZggkJavUzd
	 cQgH7Sb0xSOjwE+1PPz0CttXdpZl5JSV9HyzruWD/nCPEmoOGKpzln4dr+jnuVpM1rtXl
	 uyw/yacNDM9en8REbq6ec5ksIBdBlUfmxTMOXyqmUNgdoivBiD7hQcrfZdcwcaP2IP6Rr
	 HrFA6dl4rhumuvlrpRfwm9fEDwWc4vEFuwGajOYv1FtyflOysKM3nKGpCHS0qfQuLaWlU
	 15V7ds6PuD6WunFlRErZVqzKhEs9ooL9EIjevEEuVOVw7yaeqITQsy1hzOGMy9O5Xug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
	b=gJXEJx7c9mJ/uwgEeFKwgV9KSGv1MGKCqxXaNBH9BnqIPQdBBFLRE+xXdGrsR2PxCJ6C
	 hqoIY5htkTerevHyOgcBph08shnhb/Kgb0zyJpVryvurnaC5RKFh6gTW7pPR6ieJPOOvx
	 jEKGa67hMc3TC0Ji9mv+iUYEeVGEHQaerrSRAfjKXLuwtAEAO/ZXbwQPc0bAwiQsJJehS
	 kPbWmGJMXaDCdd9fJLA+RvPc17NcH/8Z7zrWWNILeTqkcPaeoMgdUJ+7CoTaXhT0U3LIw
	 hFHe2k2787AYhe90bEzUISBH9odXW6UbSbXxVQw5Y5dwKzjFO+IHlF+AVTo1hT2crsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=U8ZtIEUS;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64530606B88C
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64530606B88C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=U8ZtIEUS
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11283305e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596747; x=1798201547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
        b=U8ZtIEUSrDERBW1kxJVhbP6emxdnKLaZJbJGcO9RuIiuX/yWQdP300JAuzWV7eLVb9
         dYgVkr6y4oILMXwZwxoznWpCj2U/PnZarf2AKSslejl7c3Lb/hXxTeOVewDy1Vm1TeK4
         jTsEKUUn8Ml48CfBKVU2LX8TlkXOidz/GoqG5JrAik6ufGtS7clBgtq0YFavxaAw+j0c
         X/wjqI6rccCiVC/JYKSAenk029E+1neJFtQx+BXmeQbSpSmD1lbVeGBqZXlnDS5CF2fZ
         cGATcZKzKxyPMMqDo71hcXFPR9XyapMlelCb+Uc4QWk5K6hkeCpjjg2Fr9SKhlaHmUZQ
         Z3ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596747; x=1798201547;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wnbe/+kPyU/UnTU1BQdi2ArcCubWtMF/wamDk7N35nU=;
        b=nRMr5VNjeTUgkhn0zE5+Ithhk2uWYQ7ib3r6BNpX7vGuktQA03d2ZZ8e4GlBvSI1j4
         6XbBRrCFH56roP2cPIactH/lxTarGzyZMB/4iLRccpHFmvcg/X4DfyDZfDtX5pgiECs7
         +rjbBtR6pEsKF9+QymalC73ZrRDKt4Rbyhxq3i0AADCdN/sf6vWt+l0D5GUtqKQeusiJ
         i+t6g09iv1ng+zYWT7Xav38UWg8Cqfv+auLSMKCg2QzIqXCOdhw+KOTiFx0+Fy+PoyFk
         Sy5FumalKgZ+VJALqWxqliLiq1/l6yoJPz+8J1FqruqlwH2Vd90KifIXIGYbYODzcJuK
         lALA==
X-Forwarded-Encrypted: i=1; AL+hErHtRvS6lH4w7b9T9uk/NfEk4BQmDlE5byIRXzdUtue525/pUyAiLF4eYWjBQLNZEg1Aiotwn/tZRLXP@vger.kernel.org
X-Gm-Message-State: AB4q+uH7rMSzzxseqosAMEfDl7OyPij76GOfRTaa6yFPpmk3am8FF5md
	f5fldrT8xf8yKR6VTtqbmH2DcU6XDLlU+mPxPpNm/yHV4JSv7NE05CNxVBnF2PhXK2o=
X-Gm-Gg: AZFdTZfm1vYHiCicYLdu3gpjd22FvGNlosIIPE+E0E29y8CnJ8idiJmO0LWFBXF3pfk
	WzRnUcItAU9gQaoX31pJQjcd8SMKOKpXV1L4G9KHXYNzQDVCypFBygSVkLwx5nQwPX8WoqZlTmL
	ttulEiWir2tJEQfWGn9dg4RHR3rXH+ssw813WvQ7qXuBC3frkGBwmdbLSE7UJKTsS2rdOOfeDK8
	LHGKRBQhPIuuTIqv31K6o4L9PDH2m4ef79fk4Y0UtHBXljnu87oJMbgYo7YXu9nGUfCoR+8+lTF
	XoGWdglCBuJUnlRdu10c+urzMcmsda11fExwRdbaxsLxBNgG9CiwNIJ6DVXQ9DiiqafaOgCN5ZD
	354wTN6HAgNnyT4FyrO6ZPo/3qqJ3/OQ9vEoIVKa69U0ly75zmiFjmRKOKENrqy6ST8fCOwZe3Q
	H8RE+ySRMiNiKQICPZ4n+j9z7KS9JIGtMYOwOgz0Om28GJmtSpEy2Ng8W0z2l558Ct7fwfm5XOl
	RPEIMqbxHEFoeT0BhwzeVF+T075UHU1ttNXZXzD2ZN+7ZE++bm0oQucJ+9m7ARJmITroR3hn2YZ
	YDLru9uV9R3gQoUkeSGYUV1qKjZXXCOl/wjreCkotZDZuvWYHYHalJqLSrIfxKLNFpZAGAZWeqw
	vpYludbdSznR37qbm5pfcW2Kd1eC4ZFng5joFt+IWwBDFWwTim04=
X-Received: by 2002:a05:600c:4e15:b0:4bb:a5e1:7497 with SMTP id 5b1f17b1804b1-4bd9e0df59cmr86049065e9.32.1797596746694;
        Fri, 18 Dec 2026 04:25:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 18/51] ceph: drop a reply if its session was torn down meanwhile
Date: Fri, 18 Dec 2026 13:24:52 +0100
Message-ID: <20261218122526.3429257-19-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
already unregistered it, failed its requests and removed its caps,
and ceph_fill_trace() then adds caps to the dead session.  This
becomes likely once a fenced client stops waiting for the close
replies before the teardown, as replies may still be handled on other
connections then.

Check the registration again under s_mutex, which the teardown takes
after unregistering the session to remove its caps, and drop the
reply if the session is gone; since commit f812377be58c ("ceph:
reject mismatched parent dir and unlock new reply dir inodes"),
out_err releases a target inode that is still I_NEW.  Publish the
target inode only there, under mdsc->mutex: the teardown reads
req->r_target_inode under that lock, but handle_reply() used to set it
without any lock held.  For the same reason, clear it under that lock
before releasing it in out_err.

handle_reply() takes mdsc->mutex while the target inode may still be
I_NEW, so nothing may wait for an I_NEW inode under mdsc->mutex.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v4:
- clear the target inode under mdsc->mutex before releasing it
- document that nothing may wait for I_NEW under mdsc->mutex
---
 fs/ceph/mds_client.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index a8cc14dd1033..85512a9a5d23 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4202,6 +4202,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4316,7 +4317,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4328,6 +4329,20 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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
@@ -4408,12 +4423,13 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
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
@@ -4425,6 +4441,8 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		doutc(cl, "reply arrived after request %lld was aborted\n", tid);
 	}
 	mutex_unlock(&mdsc->mutex);
+	if (target)
+		iget_failed(target);
 
 	mutex_unlock(&session->s_mutex);
 
-- 
2.53.0

