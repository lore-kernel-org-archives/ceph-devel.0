Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797386300;
	b=ZNxd8zD6xBCOXDeXQkSwMY311q0meO+jlu5Ju+oeVyJQuIuA0mkp+x34m+1zISTsofX+
	 CCyqZNAh5Ftpfan92VD3Hsde6SMh6pmt1gdMfdl20ZvIXWl04DAv4ZgDnnK6NcubKbCOr
	 eCMaAowh5xFlO9duXI+zbM2eRQ2IREZ5GtD920sHlGiFzGQVGAkWIUCZLbuSLQ36ZbK0K
	 JcFW2mtVfyVWcUC4m7703YKfdQfHMe4526Y3z+jz7KS3vHfxQ3a+i6L5DpmlSTCRR+MZV
	 dy4ZNg5nMbbtY7AV23pLtg7CAosFxB0WjPhxq+jmDPCPuhSOdgGx3qNVQuZz5OinufA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386300;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RJ1IU3eNC8LqtijfO6639ozXRbNVIMTEYhXB9ylYP/k=;
	b=yUaTlJ68FDEuY5EFEBL7IAB2sIYC20TlfuZLlPo+3YpMrw5YD3jJqxxoeeuQPl7rdaUR
	 ft254sjnYIZQ5Il2vApsVuzziRTiS2870x6mRVkEjvvlhbeAu0k87292XRmxjtG0VRCNQ
	 2APn61Mz52NubdrNg3YeIMpLh2ahvjRw08F5E0mhIKUfZ0JTFOC79mEXHCE83KWikiWdE
	 xDsrerQfUcE+kbmAXbLHun3/jFlEcayuCgNdme+20qt8udc4tbDof35Yq2GC2yE9bHm17
	 R8eIsZZ+yY5Fad4cKGUjZ8kH+8CaMJaQEFJ4ccyMNEQGZBoLbpbvxdGl82aKAmT+EDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlVqpVnQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92AB606A33D;
	Wed, 16 Dec 2026 01:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlVqpVnQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797386300;
	b=n/HgHsaDOqd8FUzXSZ29nzkVbzQXST0lF6UBSZmEZs1tyqaTX7jJvgmoAMIOsysLhI5e
	 m0v+au2d+BsCJ3UXLZ9nHClbOGindzKvDsn59LhrPNpgzYN9/qehykACKoGo2ObHby28M
	 jZu4iC15Z26yUUNYhi8WSwhT2+eEA/ccWbH/E4kam9dMEQDEdrp7ycMUMLexUsOcYY+tm
	 +XjEqa+llrsqn7awUeCUWoPPHQbZsYrcLTb/lLOobhB/CdewAPklTn+jpBTh9KeM0X4HV
	 wRsGU/dflHXautIFtSvtNr3VeKEfjeBo1Q2mRrAfpgvJhN24ZHDiDBC4uNXmtHeuj1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797386300;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RJ1IU3eNC8LqtijfO6639ozXRbNVIMTEYhXB9ylYP/k=;
	b=xIrSGTCi+Mok3iNl25yeshfgp79UPmqIag1H46Jvj1X2ZOpi1mvsIGB2UTEQ8C+XMPuv
	 MVgg847yCXQBxVk+oXDGQaVN/TVt73hMSX7prnw8vO/PYDtkgVOghRiJs85Sn4qarcSsV
	 YKpDw4B7lYAlhFKM2bAHZbvJggpfHOemmrdrr69hi7GQX6rl9w81b1Xj8MDdQFT0fc+m8
	 CuxZFoS8L8imyaSzIJHER6NjmBLuKWPBv3aFNLrVjHyTvkdevL3K434x5FAbsZmquwA/a
	 Ag7MPAWaWB0wyrBsp/DANE2MpRqdJF+VqYdmXH9lAItfcZ2hSgCbqfPkd5HfJsplK9w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D57E61F01569;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386300;
	bh=RJ1IU3eNC8LqtijfO6639ozXRbNVIMTEYhXB9ylYP/k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YlVqpVnQ5ZkAWWhwROBl2FHwrgAJp1Epq10kQojQMbjj1TI5UDGmzLLiV1vjGE/mk
	 dyuF/lCvr5QBQoj1mIacFR0oC9ozK0NuiQETrevJyfoSNnuu5md6P9M5j1QuyAHQJy
	 IRFcAkcLkuTvmlgfewjNU3GUM7XeF2kWpP6lqNOOjr/SCwn1C470HKMG4Y2x/zO2ri
	 7XjJKP2hjMAjQMzZJJkiNsI91V0bXbgoLB71B2uNvpwboY2urTmolH7es8Boz532Zm
	 RTWm2TCcuby363NoR9AekME+fdNWFdMRtkKvUlk1zvrM1kDH0tBdUpVtCLWx8MrQZo
	 a9PJuwE4ExV7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DFCF54447;
	Wed, 16 Dec 2026 01:58:19 +0000 (UTC)
From: Xiubo Li via B4 Relay <devnull+xiubo.li.clyso.com@kernel.org>
Date: Wed, 16 Dec 2026 02:58:07 +0100
Subject: [PATCH v3 4/4] ceph: check the caps of a closed file the MDS
 thinks we read sooner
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
Message-Id: <20261216-ceph-drop-stale-wanted-v3-4-326f3996b5af@clyso.com>
References: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
In-Reply-To: <20261216-ceph-drop-stale-wanted-v3-0-326f3996b5af@clyso.com>
To: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
 Viacheslav Dubeyko <slava@dubeyko.com>
Cc: ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>, 
 Xiubo Li <xiubo.li@clyso.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797386296; l=2893;
 i=xiubo.li@clyso.com; s=20260625; h=from:subject:message-id;
 bh=+fxzN0ivwwlR/gZ2chtBntXRP/ae7mW0Gwwmiz1fwR0=;
 b=Z0UEFT1hTqy1M1+WDraDjOqQgxwofe5BNUcZHW8+h89OdC5ZPrC9ykrif5i+5KrqsHQAJdMXv
 EJsbmNlftHbCJmTUycePy8S+cxmbUc/0Wh4STtqCdQDSIJh6m1lwl4q
X-Developer-Key: i=xiubo.li@clyso.com; a=ed25519;
 pk=V3NGr0AgAopiUhaLY51ipBkLN5LlcLhjOEfLEq1RoZ8=
X-Endpoint-Received: by B4 Relay for xiubo.li@clyso.com/20260625 with
 auth_id=840
X-Original-From: Xiubo Li <xiubo.li@clyso.com>
Reply-To: xiubo.li@clyso.com
Content-Transfer-Encoding: 8bit

From: Xiubo Li <xiubo.li@clyso.com>

A file closed after reading is checked again at caps_wanted_delay_max
only: the earlier check at caps_wanted_delay_min is for files that
hold write caps.  Until then the MDS still has Fr in our 'wanted'
mask, so if another client is writing the file, the filelock stays
in MIX and that writer has no Fb for up to 60 s after a single "tail"
of the file here.

Queue a closed regular file for the check at caps_wanted_delay_min
also when we hold no Fc and the MDS has Fr or a write cap in the
'wanted' mask of one of its caps: the files for which "ceph: tell the
MDS when a closed file no longer wants Fr or Fw" sends a message.
The check then sends the one cap message that tells the MDS we no
longer want them; it would send the same message at
caps_wanted_delay_max anyway.  A file opened without asking the MDS
(caps already issued) is not affected.

Same test as in that patch:

  +--------------+---------------+----------------------------------+
  |              | before "tail" | after "tail"                     |
  | kernel       | ops/s         | ops/s                            |
  +--------------+---------------+----------------------------------+
  | before       | ~120,000      | ~85, as long as the test ran     |
  | that patch   | ~120,000      | ~110,000, from 60 s after "tail" |
  | this patch   | ~115,000      | ~120,000, from 10 s after "tail" |
  +--------------+---------------+----------------------------------+

Reported-by: PATRICK BÉGOU <patrick.begou@univ-grenoble-alpes.fr>
Link: https://tracker.ceph.com/issues/83627
Signed-off-by: Xiubo Li <xiubo.li@clyso.com>
---
 fs/ceph/caps.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 8ccfa5ac446c..db02e081ffd9 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5599,10 +5599,20 @@ void ceph_put_fmode(struct ceph_inode_info *ci, int fmode, int count)
 		 * the exclusive caps from us first when another client
 		 * looks at the file, e.g. stats a file we just created.
 		 * Check again after caps_wanted_delay_min instead.
+		 *
+		 * The same goes for a file the MDS still thinks we read:
+		 * it keeps the filelock in MIX, and a writer on another
+		 * client has no Fb, until ceph_check_caps() tells it we
+		 * don't (see mds_wants_unused_file_caps()).
 		 */
-		if (S_ISREG(ci->netfs.inode.i_mode) &&
-		    (__ceph_caps_issued(ci, NULL) & CEPH_CAP_ANY_WR))
-			__cap_delay_requeue_idle(mdsc, ci, jiffies);
+		if (S_ISREG(ci->netfs.inode.i_mode)) {
+			int issued = __ceph_caps_issued(ci, NULL);
+			int mds_wanted = __ceph_caps_mds_wanted(ci, false);
+
+			if ((issued & CEPH_CAP_ANY_WR) ||
+			    mds_wants_unused_file_caps(issued, mds_wanted, 0))
+				__cap_delay_requeue_idle(mdsc, ci, jiffies);
+		}
 	}
 	spin_unlock(&ci->i_ceph_lock);
 }

-- 
2.53.0


