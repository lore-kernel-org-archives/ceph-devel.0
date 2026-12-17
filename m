Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526823;
	b=so9H7WRf1pEOTipFY5syyB5BHMWaZP6/lIOUXl7HpvnOL0sFklzn923V+HCpi6XvrF4S
	 mae17GLj07r8gIRbExjBR6de1aHnWUjSA4rIyCZnNQ7Oq5aY1fayfG7pgY/sy/+6mMXdN
	 NAbtebCZK670qBZFbmT2ojADvfIT18v3pLpBNz2kMumDli9MIMFla8//HQrZsXi/ml7Y1
	 dB6xPWhhQU+Qc/vxsVlIbrt/aEujWjpSniUrdgNZba02q6vMKONGN83xu6IKiAD2zLZ5V
	 GZD2YJvAR94zpIU2flpjuVJ/MFpbrX6vcMk9V4GNyfsG0r25wfY9EziGk54ZZYFRcRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
	b=xxvMjTQ9Jq2G2ledKz8+U6NsDKfACxFc2PF4aeIUOgH4kY20dr+0C8CIBu/iVS2qgE38
	 NheQdXJjHx2oI5bGFwKB7sbkfZT271xnfyRcTW3uPo+eRpWEi0i1E7GbAt4o4Z7cQ1SPn
	 uhT1FnhzJrcN/ODbW1T10314nhseYhGH6OQrjn9K+4xajbxPZLGMhfXq7otBAh3GPQuNJ
	 QIKcSv2f0aouTpKxwIEMSJA5/FZoZg3g+ProOLUi6kdVLNSCw1pq/CMdpAJk9VEfsBIR+
	 CRWZWlxQ9mwUWhQAyPwZdJF7iNfFNWts+CQV7ii3ZHLm3npgtYXYLu9r6UdeQNkwywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aMfGcv1z;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C8DF60A381A
	for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C8DF60A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=aMfGcv1z
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so658655f8f.0
        for <ceph-devel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526821; x=1798131621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
        b=aMfGcv1zel+7f9pgJA5vn3GzfR0FjZMOH4cNc7iDI3bYJHsr8O4UVH8HHH7hQp1T6S
         GwG2otxwK6cQcl9vYQoBqK+khH/KF+DYGgijkfh+LYTgNf4TYykCBCfXSAwgicyHf0iy
         5M0yKS4ki34iD92XiUtqB7MOQFpuimJo9cu2r8Q55j6GdTZFE7CcqRNZOmOzKTmkRQht
         J+BKL5yeDO7Rt4EjwaHByq3VP1GiyB9aLfUW91uQ06j1pjTR477Tz0DxlkwIOf3y4zY4
         yBxehWTNV5A6d6ywBoK4Xfo6vYh2Z8oKjqeM3SC0d5HxNwK2WV1SgI3tveYZH7V/xZQj
         f2zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526821; x=1798131621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m9gZ1jf/F7ynAZhY2lNoRcL+RIzNjvGmojI9GICl844=;
        b=T4G9nMKiDsEqfgebEoBhpJiB1WUBwOH3mXbSzhDwuWA+BItW1RInKepqYpyERwAj0y
         5ltq9wsssENN9IVXFodojvC7HADnMTR4N6h0HgHtD+0M+vToJ9+m8MQ9VZktruGcXl//
         D3fLjv7taAVa6hWu9cM09XfguasIQuCvzomL4MDD9T2zySo0OSwLS9v+9c+8ZQGdHj5K
         nKBne91ophwH6HuTDWyHEsvfdGr2AnlMgsj5tz+l8kte21ROUmUFsFGlYXkr9XjH16tX
         8oDSBNZ9i7i1SbhYT+L/jmotQu1hexgXXMoX08gN/hASZio0/LGxCiQbBtJ36yUfdtuK
         9y0A==
X-Forwarded-Encrypted: i=1; AL+hErF2vJoH4Qo4xPLYkPD/02KSEMFYqT9Cotv34T4h7/37MO5gtTmgT3qaOmhJMrRGysie21nIS8NHPPUi@vger.kernel.org
X-Gm-Message-State: AB4q+uEAcSZ/op1NbTLaCADC83C3Ce0wFagqP7a64ApYR7yvyH2dgO0k
	9DTPkvuxXy2yoOcoRxD9BbvHy3UbIUamOFhbUaZbArYljxEIAFgSKHUtURSmMRGINZ4=
X-Gm-Gg: AZFdTZeB3i84c9mnDJjQC7duII37Lw/iHSbS05Kg3QM81q1I2Pf5fO6AIt3WjR2wdWn
	4Y6b57ujHU90/T045YLzdUG116x30TYA9YNfZyubszBTPqioVp3yWYzuyiz3Zb2RRIH7b9LeuCr
	KISbTTGsElM38hC5p5kAIydktL3ZXC1E+tvhXF8I+ZEgwdHa+vh5yt81+x+JVTjxrAJ92c4w/yk
	TOyh4BFi+Db2XC+pLaqucYOmQivYrDAepJWhmBC/IOkuaFCelTe43YqY9uBCRgjOw9Mw2qAuZ0E
	QRuVZp4DruTN7RRuqc86ldFcuTJk+AjunWYcl+VyjM8Ea2Qg4+vnZlMdbRwoOqMDtzeC+INw98f
	JG6vrfgxzXvdmQxTkThF2gTxKIlU3feEW3Mg2Xp/GAMldURscXTUEvEHaTrey98s5KLtB2adh2V
	h6OWKC3DrWRjglg8Rz8y9RNoN5c2hM3oJS2Y4WrtQYtBatHlSLt9VCwG2Q2EMtdy0wXh1nHMibJ
	aEeF1WzPM6NHo3V8QV0RIH8bpbR/PrOjCIfbEboONnO/VWIbUQc+51ruYrUry5NDvhUm96mevPM
	FaMykjhw9/6jQDHDxQVsCtqcIE+X7p3uMrRelsqLcBM0pPjvQCkNivZ7aIaBO1LRqshVp+czwvW
	3CV3tOlwcyQ8TX3BNpkABFAAdP3CIyB6EtYMwX0mh9ruIdxwoXV4=
X-Received: by 2002:a05:6000:1843:b0:4eb:c019:5495 with SMTP id ffacd0b85a97d-4ec1d3c1b8bmr5405595f8f.35.1797526820931;
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:20 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 20/43] ceph: move the auth cap of a forwarded async create in a helper
Date: Thu, 17 Dec 2026 17:59:32 +0100
Message-ID: <20261217165956.2732454-21-max.kellermann@ionos.com>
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

Preparation for the next patch, which must skip this when there is no
inode yet; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index e260baab60b9..b93de80c6e21 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3751,6 +3751,46 @@ static int __send_request(struct ceph_mds_session *session,
 	return err;
 }
 
+/*
+ * Move the auth cap of an async created inode to the session its
+ * create request was forwarded to.
+ */
+static void move_async_create_auth_cap(struct inode *inode,
+				       struct ceph_mds_session *session)
+{
+	struct ceph_client *cl = session->s_mdsc->fsc->client;
+	struct ceph_inode_info *ci = ceph_inode(inode);
+	int mds = session->s_mds;
+	struct ceph_cap *cap;
+
+	lockdep_assert_held(&session->s_mdsc->mutex);
+
+	spin_lock(&ci->i_ceph_lock);
+	cap = ci->i_auth_cap;
+	if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
+	    mds != cap->mds) {
+		doutc(cl, "session changed for auth cap %d -> %d\n",
+		      cap->session->s_mds, session->s_mds);
+
+		/* Remove the auth cap from old session */
+		spin_lock(&cap->session->s_cap_lock);
+		cap->session->s_nr_caps--;
+		list_del_init(&cap->session_caps);
+		spin_unlock(&cap->session->s_cap_lock);
+
+		/* Add the auth cap to the new session */
+		cap->mds = mds;
+		cap->session = session;
+		spin_lock(&session->s_cap_lock);
+		session->s_nr_caps++;
+		list_add_tail(&cap->session_caps, &session->s_caps);
+		spin_unlock(&session->s_cap_lock);
+
+		change_auth_cap_ses(ci, session);
+	}
+	spin_unlock(&ci->i_ceph_lock);
+}
+
 /*
  * send request, or put it on the appropriate wait list.
  */
@@ -3903,8 +3943,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3924,32 +3962,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
 			}
 		}
 
-		ci = ceph_inode(d_inode(req->r_dentry));
-
-		spin_lock(&ci->i_ceph_lock);
-		cap = ci->i_auth_cap;
-		if (test_bit(CEPH_I_ASYNC_CREATE_BIT, &ci->i_ceph_flags) &&
-		    mds != cap->mds) {
-			doutc(cl, "session changed for auth cap %d -> %d\n",
-			      cap->session->s_mds, session->s_mds);
-
-			/* Remove the auth cap from old session */
-			spin_lock(&cap->session->s_cap_lock);
-			cap->session->s_nr_caps--;
-			list_del_init(&cap->session_caps);
-			spin_unlock(&cap->session->s_cap_lock);
-
-			/* Add the auth cap to the new session */
-			cap->mds = mds;
-			cap->session = session;
-			spin_lock(&session->s_cap_lock);
-			session->s_nr_caps++;
-			list_add_tail(&cap->session_caps, &session->s_caps);
-			spin_unlock(&session->s_cap_lock);
-
-			change_auth_cap_ses(ci, session);
-		}
-		spin_unlock(&ci->i_ceph_lock);
+		move_async_create_auth_cap(d_inode(req->r_dentry), session);
 	}
 
 	err = __send_request(session, req, false);
-- 
2.53.0

