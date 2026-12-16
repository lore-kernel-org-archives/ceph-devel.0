Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441160;
	b=r6n98HMVOjT86bPSOXrZe82b/nlcAFt1kihqkoyAcUt+ssfWvZIZl4G2QkErT6QDmQCu
	 zuN3x1PXNUJYn/h1FAwSMJak2BM743ZMwu8MnoMCHB8B0mb07ZiKfNUSIFM5bpYddQfWS
	 eM4ctJCALst5GiB1TbzpBXE8MJxSrJH7t+LLpWM1VJDV4bshE1lNjUzGQcMdQsC5HUCXp
	 ym7Nc2NnDFOeB99nzTG1TyIgElN/Tihhadb2Pjx2r9yUjNUZb8MqPH1/aC5DOaOQpw0Bq
	 zXZQXUOJmof86c2njXLyX3LN44kDTQ7P/kz+tF3vH2KpIF4Betakxc91rdH1YEapMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
	b=5M9ytYKVVEwvZRBUJNPSJXYCn2fipZdzR5RA71P6HZrvpGgnWRD/r08kNxllox6hfk4/
	 XveNNHXED3jc2qKFq9RB5YETFEhqHHawDXeNCBREa8o7RV358UQyaoM8u8x7SeJneU6MB
	 LmuzRFjk3aU+rPf9s4uM4uoXy654PmdEbhEKLPZFX/Jj9g5KOl/6gqQciVnNqmTbBsKci
	 RilXce1o93CeTPvkUT4tcGMbT8S5qMVLAogXkgRFzawfqXZoCyvYZUpJ/F49xyAF0mRy0
	 UzUtcdguvY1Z3yF8DcWsLIMHtqF825tYCeJUAh7YJqgyg6v1lbNg1Q5I0oR7vmht/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE58560A2626
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE58560A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Mn8zIIWM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso21494425e9.3
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441158; x=1798045958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=Mn8zIIWMsrhsZDtZqFkNqqz9MprRYADmT7p9NkraTAYsUyNhdZpYpfRCYNHEZ44fjz
         PKZ35hWkCFgeGxkEChEjxEJj07WK2zXHwSTspXRTeV0U6wAj3zhradbqiYjQrtxFw9yj
         9AvgTqeOIcfpADCE5uqZzXek6nw9LkMJKYVNBahe61xOwpFOni0QEBoB5Bm+bkuyhBat
         8yHGG82kwTnMRD/lh0OgXD2yo1TXOiZD3WCx+PfRW5ouZb9GX2HZxSnaKaxFNrXAlDR6
         c1WyzxcfVsRAT4biQ4rpawYhNGp2VWQW9TNaH4CMGdp/tWV0b6fyxc7KQdbhy7HVOhI8
         4jQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441158; x=1798045958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VoGjeDWdn8zMuhmW8GS71cZxUZCUi3pn4oosT2Lf8Qw=;
        b=T0dvPJQjVzg7g204Ch/Kk3P8kvezpjWY/1MALnuipwkO/3wWU6LXGNLki64NePs1cx
         khFJhqhkYfY5IiflWZWUK5SRSyQ5C95eisMtbSFF5CBXGL6lvN2PdD0EfMpEwI+bW8A5
         Z8wuaSkPJQ3CmiOEddauX/oGdjL3d80+mLoCzdhhB/nYkygF0hERSCPHNtckr0qFnzoW
         0IOeI3dd6/mMyp7dVrNkZys/34VzmE+RM2+GGS2pjmxdIVwoyC8H/ftKzJfJEWLxFxJ9
         0RLzEWTJ2VoWst19djAwgsdkkLrmtJOfVrp7V7Boxnm9qLwt+/mEFsjxjLFES/8YOCwf
         wwVw==
X-Forwarded-Encrypted: i=1; AL+hErEtq9ECtfgm2KM8LeENOUuW/7wNrsmTlrnPqwXqEDCjl1RYhag3rFrpa82XZHkwBucZAfrlMXsBQjKI@vger.kernel.org
X-Gm-Message-State: AB4q+uE+vSvVAU5xvQcCxqgbGPVtA75DSBQN9klPT68sZaFjT7+jj3rz
	SmWSTopHA4F/ZM2zlH+JvU9UtGORUxOl3t8XHBr7ql6Hg6HotzX113Ql5moHNg/jbUY=
X-Gm-Gg: AZFdTZeVVbcZLVHriQoHqh19pTIeP154wjqwhB6s3ibO74X37+u5hvrcmTg9PLryjVj
	O9hZhKXmOsHoRxjlDkwfQ2qO4kkpppyBCzsWM4rpb4pvOLvs9kQAv4DlWNQ4bfdg2k580c8bnhs
	yESax2SBr8GgZ9ij0pU64EzfPDmZ0cFcQeqsoFMsFDYHlTeII1QakYPm7rdA8DYV247ka0Wl73p
	SAubQM0pXNLAybNkzThApzCHuzZVZgsQzPx2/73XZPCLGgQAusktz3I5gY7uqNXy8TOQYB3rWUy
	iKjlFPAdKQF5TL0zS7/c1DJgIxb3sRdO8d2Y/VHCuhnPF3YbTUTnXdaxWkqy/sPzuc5htkBp424
	SsoBcqXb9VBJyguhsPgL6UxgBFs1RyshETXqX2UaohM0FHP3wz+v8tfI6YiwsRiWlxnvqhowqcj
	ACxUjViJHn0JH8NNBCi5mDMP5yHQZ1cj2OuwBC90YpYuDGQQk0DGaWwa5glK6YbjROyZieul0LE
	CNiry2B0IViUIOqR+IjGNh7pcRDC8fLlxNvI5GLOo/ZRG9y8XPpy86ZxXRx02QZECbnvnDT1gS9
	bRrKi5Ta9bXE+hLzGak3z1Kyu67k1xqhXgw9SmguatYDpn2xS4VznJL4I4sEdAl4fxxQUIJQEJk
	8pXgJoKSNTfJE2HFWTQCmnRmJA42SNJPSz3UHiBkwIbOsUdpUxw==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:8835:d13e with SMTP id 5b1f17b1804b1-4bd92d19196mr65688765e9.15.1797441158450;
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 06/16] ceph: drop a reply if its session was torn down meanwhile
Date: Wed, 16 Dec 2026 18:12:14 +0100
Message-ID: <20261216171224.1546604-7-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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
without any lock held.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org # f812377be58c: ceph: reject mismatched parent dir and unlock new reply dir inodes
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 59ae0f4397e6..62be4288e109 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -4182,6 +4182,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 	struct ceph_mds_request *req;
 	struct ceph_mds_reply_head *head = msg->front.iov_base;
 	struct ceph_mds_reply_info_parsed *rinfo;  /* parsed reply info */
+	struct inode *target = NULL;
 	struct ceph_snap_realm *realm;
 	unsigned int nofs_flags;
 	struct dentry *lookup_dn;
@@ -4296,7 +4297,7 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 			mutex_lock(&session->s_mutex);
 			goto out_err;
 		}
-		req->r_target_inode = in;
+		target = in;
 		ceph_inode_set_subvolume(in, rinfo->targeti.subvolume_id);
 	}
 
@@ -4308,6 +4309,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		goto out_err;
 	}
 
+	/* ceph_mdsc_close_sessions() may have torn the session down */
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
-- 
2.53.0

