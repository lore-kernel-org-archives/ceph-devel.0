Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839555;
	b=Gf2r9N314FvKKn9wa+VYGpW9PKXykRdFnhLLbg4ZuDDYeVAkPT7UoprtEvM6LRxg+3M/
	 PfY1pYo8F1OQWjGLg45k50RhpJRmxnaGhr1CzhZkFQBptuUYTiCJGczr7C2XFa+wJDXnE
	 BUpkAXVAgIaicb64HXZoLrz6M+beviFHb+B/J+xL0zjpLfTtu4aZxZcNQqcWuHnmTSz29
	 ZFsqMoz3IQnsNd84lNORCbdURyK54SBaKMYyY4q6Q0YGh38VfCtxiT8eDZn7T7F4H9XvL
	 gUWOL1+aXd/aFsVCYJTQwka2TOUlVUxXWO5tv+Lw4ZMyFoZPxlzD4zUvGodGGGb8MvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
	b=adK0U6SqrrAau5cZBWu8fhesPSjfjZjy5kjVjSySOyyj2FOxSbz2U/V/dpP1gnSy/IZv
	 LmBbbJ1QCvHVYIvTEujS+Z81DgLgPIPtvHrHVoeUnxQ4kdRLHShy5uoI3PdyLJ0coag0l
	 Qs8WjJSEyk2eUFtu3IN2PFP9SWZbSFkLuLf0HOpUfhVN0qRldfuukduk/K2Wdn4ew6JGw
	 2kfneM2M1s+AUTGVGi8+mk6V1UCUK3Q5v0khNnDCRFJoCByoUu4wPS52vAF1CPg2bkeO9
	 NZx0yZFeCedt1XAf3fVQw3k2hnJ7Zy6pInGTsK3tc0YtquDwNdbNz7wQmdioSTQwu8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA4A60A382F
	for <ceph-devel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AA4A60A382F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efb90d8790so458082f8f.0
        for <ceph-devel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=RSo3UL2NrI1zscmeikdyt5YNWn7ZKNmr/KqnIfKG1oCyDQOSFIht6ua5mLGQJLSuZM
         +L17vzlJQisv8PHeKj5UuKpnjt+KIRPtErr+fGiARnSIcqa8t78WEUhJFYghGUORZZMy
         bH3tjYBymkdp0mFOUmiIufK59rEBvmVhCJ1V1HoquVrQRGnoZQqSYjcDZoo6r9FYwy4k
         5Kzd2miZg5vr0PyU5Hmy/Dx6LtLGs0SbPvSBfXoeo5lCxDbnmk/Wwcu7DYkkq5v2BbRI
         JhG+L9TzL/lfh+TES7pKPengG+28YYKbb1eDC8LClu31txWRSyXZIkNbOvSsWa3BFU6R
         W4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=PH1c86MmHbNpPZB4Rlcw4ziLDtqRWy5F/sFu4+UouoxNBaibS+qOmfK4MKVCvBLrZf
         YElzqIIDXi3PZeVypLby9SaMtkdwIPqx9K27X/6NOyXXfkPMhNpRu+78IfIvq0Sfq61h
         B4sX0+WQsrvA44Bey8MOOTGkDHs16PFZmOtsV6eyi/e9lzUduN/MATYE+iK6fESTsdML
         xm3Zj6+QOMNf7JRARaBIs8y/wNijjnFkaTMQGVq/9CE8fsSwr2sA8ggZnrnb+ClLstW8
         AIqZMn7q8DgLXVL5fBwuIR0nm5od4V7tC9ZkZkotl7R1EG7BbBazBiwannEYmaO1Nz+H
         DqGw==
X-Forwarded-Encrypted: i=1; AL+hErG5WWu/xuATiCXKyw8MU94yF6ObyhPDyphoQQ5Kxou3GsRo3w1DnXxLUzpvBhdP40AkMUOe6g7cjSUH@vger.kernel.org
X-Gm-Message-State: AB4q+uHZH0RkPr81rpJ2X/zd+N18O8obxl7LlSwQLDzzpGtq70+oW6tj
	fJUngEF7HGChDLCSto/PxFvDBK+MFS8bRWiHIwXZzESS0ykccqGELBv3AS+fp6nj1AE=
X-Gm-Gg: AZFdTZeYqyoOsfIyHSKft6lFn8Ff8A/hWYAZTnyeEObnrhRAvn1kwhLoSFLqELi8Riu
	peS2h0jOZbBWPQpeUngLL30KLeiWz0ZqToVvugFlixY6qNA858WV/bMCwnVG2rDatx4Zgpz4ILr
	W99lqD1hvv2B+o9AWyt20JfYHBvdsYEO65OJbfo71rX6Et7BK2kzHW9pv7n+JPYKKtSITbWVUhZ
	y5V5bMTGq012TA75CiHWWFszsGlpp7Ztp5LVnxTGZi4AmnQTBymFKEWUwLeeDd38xzc+7dIRVSj
	Blae3JVreMQwkWQEdJdCvfhhlrytpUdYIkHUu0zZWOmfNqyuoj80kMNnmbWJW3wodS0FdWTe7VK
	hbjA3oquyYjd+GFN4tZodGjmWT83OHb68+2itfGacgc6rpLWzmkBvvQ/NPFOpIfENZG2xeSkubH
	Vg228HRdwhejHoDmeKLwDvcWO0xEMnN7Ke1ILw32jcQfDgKMoVpoYzCtgfEXVI+f/4GeNXjCOdU
	YDc+LTnoyeNeTnRfTIidllC7eVxk+PA0EfyN79jfqvsJXGTRD7NzOiJW7nrMm1ysSxeNtD1IOxf
	JIa17wLX4TQ5uzzNEgjI/pQftKYXgOQK8r2OfM+37TwFIhhYy1r9NAJLy9lwkFfpGZoR311aO9X
	ztW9kxkyO1GxvlM8N0eGCRE2FvzEuoKZ1G+L0uv97IMZvOehV8g==
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr10165062f8f.17.1797839553696;
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 11/64] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Mon, 21 Dec 2026 08:51:16 +0100
Message-ID: <20261221075220.308494-12-max.kellermann@ionos.com>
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
index 883aa807c08e..d9c1544c498a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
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

