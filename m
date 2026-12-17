Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526812;
	b=T4Q1wBAqt2Yhbr5bnu1Jn/nbFqv1/0vA++bZz11fEHwQyK9dKguROxqCGqS4WNNB2vN3
	 YmxHi90UmF4DbVNr+zDMj933gbveqT52BxoZhxUI3FWXINxMo46WtNG8e8ijNt0uyFEOU
	 IXnzENJxcgSspPOAG9nRBYVMe9bnoomG5wEPpqi5U6qhOXEWpW4ngUrGgQ0OENzPogS7o
	 nzJwxaZxR9bJKEUUmxvdRd1qnE+FD3TUrhRFDgBckQePvzgVY6HeAG6rGhN8MOv/k0n0e
	 zzvk2sXg1qAvGFrcpPzVUnlO0f5ox9qHb9smPIpL+CPtb4mx+X1UXe7ywY/yBAhAf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
	b=PahgmpIjxhxtaqAvs2QSdF1rkxbEe1hRra5jExS+5mPo54El8wFbIVwhbHa1LdP+yMOt
	 O0syFr+SHDNqdnDUuf8IYlw0zDgCge8s1iu1Wyel1QGaVsicyLmA3H70yDDd4cRBsj/At
	 VzLzLlJD60Z3gnsxhUq+zeShWt6E+PjNOLWJimGqtxaY2ogtlXoWOFIPDjDKqQLvxSx2D
	 QW7pc7C0cfylFM9kbZ6XiJFi+uWYKjP1z0fjfox95Cb/vXLWwuoMEmfHW9nkl+T9a6eiU
	 lgb8BbDBUwToiyzXIz2Io+TJTYrhg9IsS+VZRlc+0EUKtBJZb1GJrQEZiNXzxq5Y1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="YKq/hqMd";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48B760A262C
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48B760A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YKq/hqMd
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so7271225e9.2
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526810; x=1798131610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
        b=YKq/hqMdt3cFmrHg7m1ewV/PYiDJLCie0Odld9UV1NlmaiHNI010nhIjXPVwcy1tth
         rF8l/rcqOO7p+Pl1uBRhvKJIRis2PF/APvIjBWLAuB4PvYbyBtUVk+xZoCYF08oel7oR
         DT099ENfoQ1liETxD/G+nnhjXwi/hutIjJhv5NOHqpfOtc0ED+jUZz39wgYdcHZkAYc3
         14viplaWBb0lmmn6rKVAHpceAxESI4SYS7zpkjNmQZa+s93cor02jYEFaRDRTuAK1jNy
         w0fvCM1wx/Xfp7FE+sHgTGIuS5tIhVo5Jf3zBSFCN0R5UZ3Kcb1M0h8+5uY+CamMYMOD
         5Kaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526810; x=1798131610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQjh+Uvk2KhrVwFE9avo3GoE9qnxgVOgE/aN0WD7BZY=;
        b=SyfOd2yiju/lXZ9gt3UAu9gKhZ2FtSuoKF+UaZtzcMQF9L/qTe1yNNMUIReCYnHrw9
         wH7jp2lBYHgbINo55bGhXIVDHsh5sNnOL1IMYKp3Rqwz5VEXtDu01iT+HJ1DK+5RqSiS
         FcRHb8TvGbt2ot9LD5cSThqlziiWQnJ4O9vXUoilB5XnmO6rxseRrQlnGu4hSSV0NbiQ
         TW3EjrryQ2wWFHYvysoHLjOMsBtNHCpd/kSEwkfNAgGPf4GmoMblJvy9Q1DWn1XHTle9
         /Tw7LmldrYXuCCHvtWWYKpqM1Qgy/8JQhLMD65FisMagDVMv9ke9jzCqUebpGeCORxlt
         p61A==
X-Forwarded-Encrypted: i=1; AL+hErEpalFmzkOhueI7dlgYKokjKv1s1QALz0I1NY4u6RpPcCldgXFb6npg1RnCgIp4RW/w9mGJcoCTtd+T@vger.kernel.org
X-Gm-Message-State: AB4q+uFXaGCv2cueCpu3rj/NPNuZqFVsGcjq0wpY92Lyscea0+T+fsCN
	ZM67ouVt+zJlgekBy1/zbj5ZloLQWwmwuw0aoGm6CzPI+1SRo7hf+MaM0/bdUtRRzU4=
X-Gm-Gg: AZFdTZduHsXfU1jCl6aqAqKMJb8DFBFlnNIUELmxc9gXs0pFktgtAEr2pFZuAayKAdK
	uTfRKuVhrwLDf0iQKDir86bM1Qolq7oUpD2q/1z0tZgFpAPxaioHuhSIs8e0q83j8gHZjWPnyGr
	ogun132rq0LLU44XG5S0VHDPPZvZ6ChrfA93ga1afn6/w2nKXtmaNhkviG5zC8u/bq0IvP34Poc
	RbiqbURxX1Zc8PLfEYCQZJ0zGkOyQNUGkLbSauz14Fkow0Of1w/Ts7YFJyvElFb91I5ePNJ2Noo
	6PdLLaAfx9u6GeEhM72ESXCfH3vCVE5YDKk8/cwi/eTgBGI1HsKCruGEr+rxn0Ct6AiL/Ni17A9
	8QD3bZ65EHRrJilPKZnEtFJUBWju0xCa+4nxiIthLn+3QDNmSWXZtRkQqI+BC/R/R0U8k7udouA
	1nZB3gyGUwAJqGOdCjo/plE60RXG/jNu7EoScHMMth/ijqpLFOfS6HMkOsPnNBZIPuKH9mCQVMv
	V1uYIA/gxHvb5w84x9XZxJvMUlw7OEPWXkcRFZPMjUrTXrAs5xijZIW24mnoCNj3h33C8GbP6R/
	Y6IyW/ueIENaIXMQavoPQ4q3xps4VfuAN6R73Bb3in/z8ktkkIoO+dcittOZBFxis4US2xAZ+i6
	Dhm2vmg2tVELipJg/EUmIvs/WRIG3d6atshDgNhFyFaA+bPexaCTm
X-Received: by 2002:a05:600c:3ba7:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bd9e0b0e2dmr43820725e9.9.1797526810294;
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 08/43] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Thu, 17 Dec 2026 17:59:20 +0100
Message-ID: <20261217165956.2732454-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 5fe29c2b42dc..480f6b4b86a9 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3309,8 +3309,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0

