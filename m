Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596754;
	b=VEB7QS90iw5OmPf/OyYYuT4xpKXQaXRfV7eplOmbcKZxOqf7PMKpAaSOoM2vyHgYLVDs
	 HkhF1cmEh++Jv0fhjSUtB7ED5rbF0bTWPyvl4+yVdLTP8Q3wF4gaSQ8xbn8sa8x27Dhza
	 4aMG37znD3RUrwHUScn4PBZU8zFHOm8PitMKuI9+vRzJ259535qQXYUmBoC3/4vIQJxP0
	 R05fNjI4Vhm+BZS3xUI9cD9rhY2+VWDdjA7z5iPZtVReWDSSGjZ7QmNXamWI1/Qt2+dZ5
	 D1hK1atuurt3CK91QRD9KBectolnDlfUvepHCvMlWDZPBq2DpXJiy+qWGvLVJkuaXpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
	b=ZauRt1zwr+/Qb5H097/te23dA2UUb//oz1rdzuNOzcRtxQQy77DwDrDNcpszIpU3y7yO
	 nvP6/R/MwdEehJsGUJPTKABqPQRORSZHGPhIchhiQy8INfIpB1tvwdTNXWPZ0YSY6+h98
	 j9RDFOLY7FU1eeY7JsDw1rORv9H7+HT0RkOT04RA6y0fNqpo0XCzA8aFIbxn6Lhg7W+WG
	 GbCSFpXRxRQ1pL0fV5Ikm4uY1OeBjnaeAodTuwWx0SUxCHxeJVVSvx0qkav5z8Qa1/Gc+
	 tBJG0zKp8bRvPZUKCSWE+jksEJIi6NvRdtJK4eI79tuvumDmogwBsxgsav68Egkm1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA2C606D530
	for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 12:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA2C606D530
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ATrTKNes
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so9762005e9.1
        for <ceph-devel@vger.kernel.org>; Fri, 18 Dec 2026 04:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596752; x=1798201552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=ATrTKNesrPSN+fygzGGIcsEKzcH1ZCIQg6u4muZsD36nY9TwfErUCt50QqtVCyP/no
         TeLfeY4qnIlchiki3hst/PTEd1+bFDN3Wgq+8mQts33hXTmMHiLCEFiFi7jV78CFkONH
         NiHvxAYj9s1jufwvigSNMDHr3atL8q8v9Ac20/qhlGSgNUbwVVf+mVbMzsD7p8RLyY1z
         OKjJSMuGkEoTag07PE5QOi6bgBetO+3+rr+Psamw5JL98yWifxwWDqVwoih5WNNyEceF
         hjKy+p8Z/UiJOusQU7aHTKv9IpIoEeAWLw9vlGIQyLfmONIWGtfjZVsLz5Mg/vp5z5WR
         5/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596752; x=1798201552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GP7tcqYKiNb4+s5cYnEaBPJM0A4XWSvvZ2tE3CFlZKE=;
        b=VEyG3b3DJHJ20yzFaNkyITwkzsha98BzVSqH+/l4apEVtE6MogAWEBPZFO7OGnV1rG
         /hgWQPj8k/DOk7FuHGV9+zL/8Z3SBR2ecCSMeJ6uS7CUSLjrFdxWEBPD/nYEt0uFy60g
         vB24RNwIRodQUCY6pjn038wB0XDTVHU9qp3QCaHeGe7I2IWOCnghJpL9O4nWls4F1eNX
         73Af3SOK/Ttp/8AxM00TVDY0/mJRYCA4N2Zt26/RchEqlthCUqOWu/DuUgtVIsKQ+tcT
         GHr9620H8Z+zp2q3gE5yRMJniQWMHith+/VTwLCsieMh1edUWKXvii+fpluiYjTg0uzD
         f9NA==
X-Forwarded-Encrypted: i=1; AL+hErF4a5xPP8Dvku8eKiQRMECRLa1RkiN2lclj4iV5YbVecYhKE9bQDl1e/fargWeZ5dC3GTLQtgUekUB9@vger.kernel.org
X-Gm-Message-State: AB4q+uE2DgbGmyJkz0JEUbD/FjDmyLT/B/KDcsXng5gheXfmTluZDEjf
	TZI5JH9JOLUpVoyyFpU8cQh33+yr7AE3m0N2dwdM9/CX2a7AafXWrt7FVy19un/Rli8=
X-Gm-Gg: AZFdTZfDZuIhIRil1Eyw3c6HfGZSY62vWR1gxEtaeGCXAJU3wNLvE/BV6vztm7qfaMd
	Zr8JhWPDf2J5I/KDys3dou+gWEfj4sUwk02yzAFtpALdMaMMUN6mjX6ihC0HeuCRfSmhheDNVdE
	FQzoI5JWpRWXi2zL5uLvDigSwTiNWrAPNaUYq4Am7lfQDc/ourLhxaUVeOx1H6byDEPM2HXhC2G
	5lxQ2EM8QmHra8ddEviyNNVpP3U4/iziemqjLCW/haXtrD1utK6K48jz7H3rSh3Xl0rNSIrKZog
	OjRS15KK6vDP1otRQOLVqzFAAnBaDLZwDp1IRt4KXAlMALekNxzZj+wbad6rJHqQCwTm2zUAbSl
	Qh19NHUKwIj7FltP3A6gLbkj7//1OFNG7djWeIL0zO94lUGFcZbeHx2udaqW1mGSfRvxcQmXDWF
	rlLaUAFQH1Rbg0wU90u9GP0HaclUVkpw5s8LhFnGH2zIyZrBJOpJfY8EWbRFqkuAAfr6pAg5a+D
	xqqJmI74wzRuL6kaJTzO6JvEZdrJkuwySujAL+t/KcOvET+haPwYvpO4obS07xE89VSwA38/1eu
	p9mNZCI9qV82xZXAkXs77DhGvDwjNka0eaeAyy6Xx1GrPZ9O1doB8MTyMDQVVctm0YxmRBqMIK2
	PdGdPUYfZZiUlNy+W89Ao6G4P24L6BmKAtf61yIbkXHYDmZoo5qw=
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr35614165e9.17.1797596752395;
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:52 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 26/51] ceph: move the auth cap of a forwarded async create in a helper
Date: Fri, 18 Dec 2026 13:25:00 +0100
Message-ID: <20261218122526.3429257-27-max.kellermann@ionos.com>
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

Preparation for the next patch, which must skip this when there is no
inode yet; no functional change.

Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 69 ++++++++++++++++++++++++++------------------
 1 file changed, 41 insertions(+), 28 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 659b8232b71d..cbb3333cfa5e 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3758,6 +3758,46 @@ static int __send_request(struct ceph_mds_session *session,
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
@@ -3910,8 +3950,6 @@ static void __do_request(struct ceph_mds_client *mdsc,
 	 */
 	if (test_bit(CEPH_MDS_R_ASYNC, &req->r_req_flags) && req->r_num_fwd) {
 		struct ceph_dentry_info *di = ceph_dentry(req->r_dentry);
-		struct ceph_inode_info *ci;
-		struct ceph_cap *cap;
 
 		/*
 		 * The request maybe handled very fast and the new inode
@@ -3931,32 +3969,7 @@ static void __do_request(struct ceph_mds_client *mdsc,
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

