Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839577;
	b=wLHte6ICUsShNSQ1WfQxWCNOoJCxPr0q32pe6QdCP95gkvS+hbOT6jzy+Tv29wtcBkP2
	 0RwYD78GFyAKlLrcyf3MMiMGIzop7m85BP6cdWWvDBMVY6oTjKOmdNS4c++khQR9dXsnV
	 WVJP5t+SlV6EyrYdUSwoMFG0KxsfPcG/tnIWPt5WePgWIyYMZX76z5PhPIwa0JrzXBm/g
	 WnXuc0PK/+hWEAW6S/xfwMMpUBRvB0S6U7LBlSLTC9JLqYnX29pTZoRVQeMJZ5UkS2To/
	 4DnZkoFJlJ8mM0ppd+u+6tgnwS2TW12AUDlx5/t22BT1KE7qOaIfXb2xDuaake3EjzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
	b=CWqaqxaaiG4p2oNBTCidGd38qqSNSezbBReu/yQVeqisSO5btzRsWlgYnXSGIwSx1ghL
	 pDQRQNpmhjYLgTqQ1Z/1aW4GEzok0entGZtlYSXiFNRxqy/iEw+ZArQcqIlbhWDwCsDaZ
	 PdSYWmWNaLKBuAGuo9+96qqJfhSNlfAfXh3r5wRYzJkc7/jDYSp0cn2icPPcQ76g0R0us
	 5HnVZf0suky4PRb3SuzD56ev545sAflThWwDibPxAgg7hGs8sTtCRZUCRvk1L+Kgv0CvZ
	 GpniPV76Rk/LiuK5Yl+EkeXqTotViKCWivLtmcJuSiRV6uBCnzXF3LFl2mj6u0f6+Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DGiyQxJK;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E424460710F7
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E424460710F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=DGiyQxJK
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso61877f8f.2
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839575; x=1798444375; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
        b=DGiyQxJKvmFIinwvEtjBP9MDgmTuhe1AoXijgSqpcA8OCrqZQKiUe2pA65GgYkttKl
         vsTnhO3fhFTH1AcsN7NyWoLqVPKcvLasg1JJ0IDFelVX0pN5hshECRCCg/DrsschRmcB
         Hpnh7gdjs5m3Y02QVewgF38zd6ZE3nA/eQOdNF0FpnzAPdNW5Rrkxw8H3XdmvgX/FiNN
         0/fGTzNKFqHfd5Vy2MWfHYMwc5FnY+1gvWxxzJxp8xDjZiDSjcgqtp/xhaUITEl7hwXS
         oFDVF5lQ2XbL62/HPCPmirtotCM45RaGPcMRsQuFXgsdaQ05rRybKEbY/EQWyhY5KPMx
         /gPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839575; x=1798444375;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vs5tipPW4IGYUBCaUa+CjpMnrZBK5TVfGqrPVCLe+1o=;
        b=w29gKkiPqYNTfR3mZxmiMyNmpnAgeERtfHOIRr1vV1qLf03CaCMEJOCv+SRJAOX1hC
         M0dzywgzGUJ54l2q9WlqTj7nVYe4TcppPtcLBtkwsRajwZT8a6Hxlpci6D7QOPOudZI9
         aYNpsgpaw5w56/+vfXzQRpCBOccHFVZJwzUv5LWEHHtPcWDmI1WqasoCUVUGKoIbhJaS
         0yzK7EWPlmc/4i4tEWcKQCbXSQOmh3DFwo8FU6vNVcOOdo51lqjI53Tmg2fAkWpuoLcz
         OLgdCv4R8CgzdMJ/2g36eNkl8OMqFyUatZe/TphytciSGpQE7PFTeB3+GrdcvT9HlEYd
         pufg==
X-Forwarded-Encrypted: i=1; AL+hErHKv/zxNngCF0MEfB7XaIpA8EpCWYT0/RWAvRrHY5v1Idl+NJsedv5naoPTt4UOMZ3fAVETIDjl6Cl0@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxA3L443I6gjhZFPl0HEVMv/BkTxFUXlOBcbzkLb7DN2xeWB4
	2U9lu5JvDt+DrZLd/8AS/hrtvo4lSzotjNrC5YPWaesQ8S6n6Ekim3BA1JKdX3xC1KQ=
X-Gm-Gg: AZFdTZeQD3Vzf8/b6wb0FvtaRwMdOAB5vDrBUyriyzIyvxc/tAyfgoRm2Aa/7kri30Q
	npEHhwqBcA/lD0uYC8R1o1mK23GZS6bnqeeb5Hp0lZjSCQ50AJv+AO+L7EcV7rrs0zamqbgRcVa
	LpubhJcOt+/G3sU0VoXyTY8/yvadNv21CzQCTA5ij/+ZVuqFXgbH/RN3zeJtvtqfoweUqnVKqed
	yW11vauv9qNMdlNxWUBQLih7OF2GyszU6VafaQDnZw5kl7pqzOO/pOyib8t5cAMOA5wsVu1N2Wd
	24MWoOIbwrPOKoNAD4kUD6xYQZGFmU+g4Pr4clwGlHN6FEWgGp7Z+xu+ugtYdpCYHnjLuZIxb+3
	vuj5BBi//uWjQnCj2+zarKjTDprtdC0kSBFbn00goNwIwoTcui/2vzZCAdmFESTxJvC36nhKZiP
	K51HKMos92RoDVcs0cOvbYPHrEfAArCRpooslOYkGtxR+VOCKEuUOTgjwZcHelNwGIrq5ClNn8a
	5vGomP4SpieDh2ElXZCkR3zd5YFMJYURHlMEXm2jnAnHmqdAN0aA2sfbXFDAXL67kWgwoAre2E5
	yWjazdvEP3BNbRSD8QIvsQNe+7PITXPHXh9p1qzxOLhvVrs8vGaWGu5kOkRpQNYIbtFjY/ONM6s
	4udQ9RQ1GvafN7055UY/rbmtbIQlA0DyXAXtSrZ81fw22Ht5C/A==
X-Received: by 2002:a05:6000:4510:b0:48d:f470:6b3e with SMTP id ffacd0b85a97d-4eee1322dc6mr6848164f8f.13.1797839575396;
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:55 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 42/64] ceph: don't dereference a cleared snap realm in async creates
Date: Mon, 21 Dec 2026 08:51:47 +0100
Message-ID: <20261221075220.308494-43-max.kellermann@ionos.com>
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

ceph_finish_async_create() reads the snap realm of the parent without
i_ceph_lock.  If the session of the parent's caps is torn down after
the request was submitted, removing the last cap clears i_snap_realm,
which is then dereferenced as NULL.

Read it under i_ceph_lock, and fail the creation if it is gone.

Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 9c498fba16ec..b8d1b1c4d737 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -688,6 +688,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	struct ceph_mds_client *mdsc = ceph_sb_to_mdsc(dir->i_sb);
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct ceph_mds_session *session;
+	struct ceph_snap_realm *realm;
 	struct ceph_vino vino = { .ino = req->r_deleg_ino,
 				  .snap = CEPH_NOSNAP };
 
@@ -712,7 +713,11 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 	in.version = cpu_to_le64(1);	// ???
 	in.cap.caps = in.cap.wanted = cpu_to_le32(CEPH_CAP_ALL_FILE);
 	in.cap.cap_id = cpu_to_le64(1);
-	in.cap.realm = cpu_to_le64(ci->i_snap_realm->ino);
+	spin_lock(&ci->i_ceph_lock);
+	realm = ci->i_snap_realm;
+	if (realm)
+		in.cap.realm = cpu_to_le64(realm->ino);
+	spin_unlock(&ci->i_ceph_lock);
 	in.cap.flags = CEPH_CAP_FLAG_AUTH;
 	in.ctime = in.mtime = in.atime = iinfo.btime;
 	in.truncate_seq = cpu_to_le32(1);
@@ -752,8 +757,8 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_get_mds_session(session);
 	mutex_unlock(&mdsc->mutex);
 
-	if (!session) {
-		/* the request failed meanwhile */
+	if (!session || !realm) {
+		/* the request failed or the parent lost its caps meanwhile */
 		ret = -EIO;
 	} else {
 		down_read(&mdsc->snap_rwsem);
-- 
2.53.0

