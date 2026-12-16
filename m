Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441159;
	b=j2VLJxp7MCzdr9ttpZObcBdz/dT4c/HBaCrZnki/yXei4nqmbfDpwGRDlPIh8eusZX9u
	 jDz+jJPzKnygB7jr4uHGLH7oxjTboJ5Qlk1omLJbrWFUhD5buby+Lx7zs1ENKkYAAvl9P
	 X7Wpsfwfeu7q3tnhViyXk6GI+jj3/GoId6wLrnP9q8+OQrfse3ROzf1bYgb0Pvc2Mq2La
	 R0MKiO4kkTBe3mHy5IJBxzLD/bbdthv3VXK7t2L+wwfB1Xk9BwpoKnHzd8tVStrCLUodL
	 PbT79FJYdpY65gnIOuMv9zOLldJWwr56T/Zp0SffLsz5jSp5iZx0KBNhorwM4Q0Xs/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
	b=INAFc4LqMeHehsBSPuH36uuX+aGmPGgxVH+BOW/kGlhyYDdNireV9FxNiUFVbo7YN5Mj
	 T2Gxoh0ax1ZB5Oyx/YI8GO5EmDXtZQP0Mi7zRveAvcLB+Wr1Mz0yTjWvrWyCo/ekPQU6B
	 gqiH/M3Ad1mm9wQCosZ1+FM+M94DpFR+nWy05w+3Rzd+B4wiLAcuNeri8/zxIEFh67Wwn
	 VB5qmZyXPS8Vxv9YB5tq53RNngR3zxGXxcd03kOAigy5GpcwCdJcnEdIbPI69DLU4S5Cx
	 OkRv29EeoD5ns273PkLXUY7ScPy+b0KmabcY2w1sddf9zgkP1pwizB6d7S7s0DG+34A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7485D606A33D
	for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7485D606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=YTvito7Z
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so2315825e9.1
        for <ceph-devel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441156; x=1798045956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=YTvito7ZufM1dW0Vw7FeQYifHtp4yuUxLvfZzL2KUBcWPmFtl0DTKEvekK8KC1UcKc
         faI6Qr090hwSGwaf9BR00clf8+orCKBAbOtln891nojap9UkVrqf9WAu2clx9yPN8Op/
         thE0pwFt07gJB/nZRwjSBJYRXsEdo1TnJUDXPw2PWoA+LbOvg6u7f5NhWc2xXe/fLgZp
         j3/fnhRr9viforGv2/YwB/tZa1P/gXoEZpq9VEgsP0x8BFjOtdhg0FaoCDUuk2PIt77L
         pXHvEtDU+2wVNQdWjnLEz7l4AOtLwM5ChyZB6wYZlc7CuK79G54oYCmHRgVd7KBRNr8k
         fBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441156; x=1798045956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lqd9xsft61ELXgdoyTi3nZJ/K28kEUcQzsjSBkK1rpc=;
        b=bRTh231INeNDlX4UGW7Ll5zgGrIdHVCDvsBSH3XEShTvXyF78kgUL6GyCkkiamQZjI
         ZoxiahYr8UjcF/ooVSokpxvyDQxBIL5DphNKySH3l7YJ0kgQzdGy/NYPay414tSfszLw
         LzyKhhZvnZbLVBywkvVuBrMcSOf94NzsMN507ST3QEsyx+8FNCogp3EZIcsHLuB2jCxh
         w6khTStPmVz5jE2KJcLi6wuPK8y1HflCJxgWKxUlJJcZL4GoVEiZBPNiUJC2Mdrapifa
         gneHafvke2vN3jFQXmjg+Wuwduh7pftvTlCCyY9YSHsZ1KEB8WVJNMZ0OU5jrNoZ0xPR
         gBcQ==
X-Forwarded-Encrypted: i=1; AL+hErE+NhrsJHjvvasDDJnLiOsZFU/Ro9nR0OV4U/N2sMkVtvlgW3eJcYVd9twsZheifgUqfVo3O6UKjsNM@vger.kernel.org
X-Gm-Message-State: AB4q+uH3USueJzBVRDzEFbiiYEJ9ETEA0NfmHRovB8H8QJ565AETqxQB
	+BTGabAwIZ7CXYd+aFlaFV/NPG/f2uq7gXAky3Uvsft3Ndh75T5vHTbvfv/xPeUiUpY=
X-Gm-Gg: AZFdTZc8xwsGMR241ZBu2al/8b92m1nNYFjZ6faf1CEXzhWGWWzSp5XHh1N3kJf7eiH
	focucnk+g18ridPX0Zsb2C8XHbihxzQDMp3LTAExLVSbiHgG6rBS0WYffluYg0rX4CCaBuMpU8w
	Y0vWnKDYUtF1HTJae7bCtRpnADl5rzVIqQAsoUjs7Wjl112YSGYC8FpFhwSTyH/XooBXiNubl2w
	zqYnGOcqI1Gkpu6ujc0Q2cwAWhCgk0AFPGRF03FZOYv13S3ez218sDNqcIzOkn51hBM9Qx5VE3Z
	ncJSSx7KLKodSd+uMGw+eAAVcLYvYez2nFvOsl/SDBye9sBu/rfuVbbAY73a3hEH86NAC3NeUQE
	oZ4I+g2s43ndj29cjAxLK5hReewuYQh8QstHpHYDMFMl7usTYiu0gFKyczfkXLKZmmvxgUFLzGc
	ZTkz4wNdCNlECWJ/qHcxB9Rqjfk+xhlTFcAYXOoyYJqrN2cO8nKR/S20UbKIzw8VRyZb87msGN1
	v2yL5O6tTutCFGt8meWJ/KYTe4iPp79P3AgUiozC2hW1CvsKeb9mvji9Zw3jRsgS2O3l/NRyOBc
	LERiCGEFRlAELbJfobDPXgipDY5HLJIpNjGKN4dyNR7pr50zOjCL8b1d8pdJ0NY5QpW+TUYRkZn
	d5bphGiAkyybh7hmv5FtkeaJUaJaVymTKp8HjLns50IK6RoAoiQ==
X-Received: by 2002:a05:600c:6610:b0:4bc:6f51:e8cd with SMTP id 5b1f17b1804b1-4bd98fae8b9mr13597235e9.1.1797441155853;
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:35 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 02/16] ceph: don't link the unsafe target of an unregistered request
Date: Wed, 16 Dec 2026 18:12:10 +0100
Message-ID: <20261216171224.1546604-3-max.kellermann@ionos.com>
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

handle_reply() adds a request with an unsafe reply to the session's
s_unsafe list under mdsc->mutex, but links it to the target inode's
i_unsafe_iops only after filling the trace.  If the request is
unregistered in between, __unregister_request() has nothing to unlink
yet, and the request stays on i_unsafe_iops after it is freed.

Session cleanup can unregister an unsafe request after handle_reply()
has added it to s_unsafe but before it acquires s_mutex to fill the
trace.  This can happen during forced unmount or when an MDS rank is
removed, and a later patch also cleans up unsafe requests from
ceph_mdsc_close_sessions().

Check that the request is still on the session's unsafe list under
mdsc->mutex before linking it to the target inode.  With that, the
target item is only linked and unlinked under mdsc->mutex, so let
__unregister_request() check whether it is linked instead of looking
at r_target_inode, which handle_reply() may be clearing meanwhile,
e.g. when wait_requests() unregisters requests after an unmount
timeout.

Fixes: 68cd5b4b7612 ("ceph: make fsync() wait unsafe requests that created/modified inode")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index af41d9b2a813..c2c408ba41ea 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -1374,8 +1374,7 @@ static void __unregister_request(struct ceph_mds_client *mdsc,
 		list_del_init(&req->r_unsafe_dir_item);
 		spin_unlock(&ci->i_unsafe_lock);
 	}
-	if (req->r_target_inode &&
-	    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
+	if (!list_empty(&req->r_unsafe_target_item)) {
 		struct ceph_inode_info *ci = ceph_inode(req->r_target_inode);
 		spin_lock(&ci->i_unsafe_lock);
 		list_del_init(&req->r_unsafe_target_item);
@@ -4374,10 +4373,16 @@ static void handle_reply(struct ceph_mds_session *session, struct ceph_msg *msg)
 		    test_bit(CEPH_MDS_R_GOT_UNSAFE, &req->r_req_flags)) {
 			struct ceph_inode_info *ci =
 				ceph_inode(req->r_target_inode);
-			spin_lock(&ci->i_unsafe_lock);
-			list_add_tail(&req->r_unsafe_target_item,
-				      &ci->i_unsafe_iops);
-			spin_unlock(&ci->i_unsafe_lock);
+
+			/* not if it was unregistered meanwhile */
+			mutex_lock(&mdsc->mutex);
+			if (!list_empty(&req->r_unsafe_item)) {
+				spin_lock(&ci->i_unsafe_lock);
+				list_add_tail(&req->r_unsafe_target_item,
+					      &ci->i_unsafe_iops);
+				spin_unlock(&ci->i_unsafe_lock);
+			}
+			mutex_unlock(&mdsc->mutex);
 		}
 
 		ceph_unreserve_caps(mdsc, &req->r_caps_reservation);
-- 
2.53.0

